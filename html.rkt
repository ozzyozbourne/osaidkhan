#lang racket/base
;; Elements are lists such as '(a ([href "x"]) "text") or '(em () "text"), with () for no attributes.
;; Here they are written as HTML and searched. Also typographic quotes and coloured code.
(require racket/list racket/match racket/string "typst.rkt")
(provide html plain-text tag-of demo? find-all colour)

(define (html x [in-code? #f])
  (match x
    [(? string?) (escape (if in-code? x (typographic x)))]
    [(? number?) (number->string x)]
    [(? equation?) (equation-mathml x)]
    [(list (? symbol? tag) (list (list (? symbol? names) values) ...) body ...)
     (define attributes (for/list ([n names] [v values]) (format " ~a=\"~a\"" n (escape v))))
     (define inside (html body (or in-code? (memq tag '(code pre)))))
     (define end (if (memq tag '(img input link meta)) "" (format "</~a>" tag)))
     (string-append (format "<~a" tag) (string-append* attributes) ">" inside end)]
    [(list xs ...) (string-append* (for/list ([x xs]) (html x in-code?)))]
    [(? procedure?) (error (format "@~a needs its {...}" (object-name x)))]
    [_ (error (format "this cannot be shown in a page: ~s" x))]))

(define (escape s)
  (regexp-replaces s '([#rx"&" "\\&amp;"] [#rx"<" "\\&lt;"] [#rx"\"" "\\&quot;"])))

;; In this order: a quote which does not open is one which closes.
(define (typographic s)
  (regexp-replaces s '([#px"(?<=[\\s(])\"|^\"(?=\\w)" "“"] [#rx"\"" "”"]
                       [#px"(?<=[\\s(])'|^'(?=\\w)" "‘"]   [#rx"'" "’"]
                       [#px"(?<=\\s)--(?=\\s|$)" "–"])))

(define (plain-text x)
  (match x
    [(? string?) x]
    [(list (? symbol?) _ body ...) (plain-text body)]
    [(list xs ...) (string-append* (map plain-text xs))]
    [_ ""]))

;; 'em for '(em () "x"), and #f for text, equations and plain lists
(define (tag-of x) (and (pair? x) (symbol? (first x)) (first x)))
(define (demo? x) (regexp-match? #rx"-demo$" (format "~a" (tag-of x))))

;; Everything in x which passes the test, in reading order
(define (find-all wanted? x)
  (cond [(wanted? x) (list x)]
        [(list? x) (append-map (λ (part) (find-all wanted? part)) x)]
        [else '()]))

;; Each kind of token is a group, and its class stands at the same place in the list below.
(define (colour keywords code)
  (define token
    (pregexp (string-append "(//[^\n]*|/\\*.*?\\*/)"
                            "|(\"(?:\\\\.|[^\"\n])*\")"
                            "|(\\b\\d(?:\\w|\\.(?!\\.))*)" ; 0..n is not one number
                            "|(@\\w+)"
                            "|\\b(" (string-join keywords "|") ")\\b")))
  (for/list ([t (regexp-match* token code #:match-select cdr #:gap-select? #t)])
    (if (string? t) ; what is between the tokens
        t
        (for/first ([text t] [class '("co" "st" "nu" "bu" "kw")] #:when text)
          `(span ([class ,class]) ,text)))))
