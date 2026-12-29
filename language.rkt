#lang racket/base
;; Everything that can be written in an article after an @. To add a word, define a function here:
;; it takes the text between its braces and returns text or an element. For a mistake, call `error`.
(require racket/list racket/match racket/path racket/string (for-syntax racket/base)
         "html.rkt" "page.rkt" "typst.rkt")
(provide (except-out (all-from-out racket/base) #%app)
         (except-out (all-defined-out) call)
         (rename-out [call #%app]))

;; Each call in an article leaves its line where `place` in page.rkt finds it.
(define-syntax (call stx)
  (syntax-case stx ()
    [(_ f arg ...)
     #`(with-continuation-mark 'line #,(syntax-line stx) (#%app f arg ...))]))

;; About the article: build.rkt takes these out of the text.
(define (title . text) `(title () ,@text))
(define (summary . text) `(summary () ,@text))
(define (date text)
  (unless (regexp-match? #px"^\\d{4}-\\d\\d-\\d\\d$" text)
    (error "a date looks like 2026-12-29"))
  `(date () ,text))

;; The picture of a series on the front page
(define (cover file) `(cover () ,(own-file file "picture")))

;; Text
(define-syntax-rule (define-tags tag ...)
  (begin (define (tag . body) `(tag () ,@body)) ...))
(define-tags em strong s code ul ol li)

(define (h2 . text) (heading 'h2 text))
(define (h3 . text) (heading 'h3 text))
(define (heading tag text)
  (define id (string-join (regexp-match* #px"\\w+" (string-downcase (plain-text text))) "-"))
  `(,tag ([id ,id]) ,@text))

(define (blockquote . body) `(blockquote () ,@(paragraphs body)))

;; These stand by themselves, not in a paragraph. A word which returns another one needs it here.
(define block-tags '(h2 h3 pre ul ol table blockquote div))
(define (block? x) (or (memq (tag-of x) block-tags) (demo? x)))

;; A blank line ends a paragraph, and so does a block.
(define (paragraphs items [wrap (λ (body) `(p () ,@body))])
  (define (blank? x) (and (string? x) (string=? (string-trim x) "")))
  (define (finish open) (if (andmap blank? open) '() (list (wrap (reverse open)))))
  (let loop ([items items] [open '()]) ; open: the paragraph so far, last item first
    (match items
      ['() (finish open)]
      [(list "\n" "\n" rest ...) (append (finish open) (loop rest '()))]
      [(list (? block? b) rest ...) (append (finish open) (list b) (loop rest '()))]
      [(list x rest ...) (loop rest (cons x open))])))

;; One row on each line, cells between bars; the first row is the heading.
(define (table . body)
  (define (cut-at-bars x) (if (string? x) (regexp-match* "[|]" x #:gap-select? #t) (list x)))
  (define (row tag line)
    `(tr () ,@(for/list ([cell (split "|" (append-map cut-at-bars line))]) `(,tag () ,@cell))))
  (define lines (split "\n" body))
  `(table () ,(row 'th (first lines)) ,@(for/list ([line (rest lines)]) (row 'td line))))

;; (split "|" '("a" "b" "|" "c")) is '(("a" "b") ("c"))
(define (split separator items)
  (define-values (part others) (splitf-at items (λ (x) (not (equal? x separator)))))
  (cons part (if (null? others) '() (split separator (rest others)))))

;; Numbers from 1 for each kind of thing in each article, such as (next-number! 'note)
(define (next-number! kind)
  (hash-update! (last-numbers) kind add1 0)
  (hash-ref (last-numbers) kind))

;; Notes in the margin, with a number and without
(define (note . body) (margin "sidenote" (next-number! 'note) body))
(define (aside . body) (margin "marginnote" #f body))
(define (margin class number body)
  (define id (format "n~a" (next-number! 'margin)))
  (define inside (paragraphs body (λ (body) `(span ([class "para"]) ,@body))))
  (for ([x inside] #:when (memq (tag-of x) block-tags))
    (error (format "a note cannot hold a ~a" (tag-of x))))
  (list `(label ([for ,id] [class ,(if number "margin-toggle sidenote-number" "margin-toggle")])
                ,(or number "⊕"))
        `(input ([type "checkbox"] [id ,id] [class "margin-toggle"]))
        `(span ([class ,class]) ,@(if number `((sup () ,number) " ") '()) ,@inside)))

;; Equations in Typst: @${x^2} in the line, @eq{x^2} on a line of its own
(define ($ . text) (typst-equation "$~a$" text))
(define (eq . text) (typst-equation "$ ~a $" text))
(define (typst-equation dollars text)
  (equation (format dollars (string-trim (string-append* text))) (place)))

;; Links, pictures and demos
;; to: an address, an article such as "gpu-programming/workgroups", or a file beside this one
(define (link to . text)
  (match-define (list _ name anchor) (regexp-match #rx"^([^#]*)(.*)$" to))
  (define href
    (cond [(regexp-match? #rx"^(https?:|mailto:|#)" to) to]
          [(article? (string-append name "/")) (string-append "/" name "/" anchor)]
          [else (own-file to "article or file")]))
  `(a ([href ,href]) ,@text))

(define (image file . alt) `(img ([src ,(own-file file "picture")] [alt ,(string-append* alt)])))

(define (own-file name kind)
  (unless (file-exists? (build-path (path-only (current-source)) name))
    (error (format "there is no ~a ~a" kind name)))
  name)

;; @demo{cube} is <cube-demo>, made by static/demos/cube-demo.js
(define (demo name)
  (define tag (string-append name "-demo"))
  (define script (format "static/demos/~a.js" tag))
  (unless (file-exists? script)
    (error (format "there is no ~a" script)))
  `(,(string->symbol tag) ()))

;; Code, as in @zig|{ ... }|
(define ((listing keywords) . text)
  `(pre () (code () ,@(colour (string-split keywords) (string-append* text)))))
(define (text . lines) `(pre () (code () ,@lines)))
(define zig (listing "
  addrspace align allowzero and anyerror anyframe anytype asm bool break callconv catch
  comptime const continue defer else enum errdefer error export extern f32 f64 false fn for
  i32 if inline linksection noalias noinline null opaque or orelse packed pub resume return
  struct suspend switch test threadlocal true try type u32 u8 undefined union unreachable
  usize var void volatile while"))
(define wgsl (listing "
  alias array atomic bool break case const const_assert continue continuing default diagnostic
  discard else enable f16 f32 false fn for i32 if let loop override ptr requires return struct
  switch true u32 var vec2f vec2u vec3f vec3u vec4f vec4u while"))
