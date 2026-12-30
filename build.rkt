#lang racket/base
;; racket -y build.rkt: articles/, static/ and math.typ become the site in out/.
(require racket/file racket/list racket/match racket/path
         (only-in scribble/reader read-syntax-inside) (only-in "language.rkt" paragraphs)
         "html.rkt" "layout.rkt" "page.rkt" "typst.rkt")
(provide build)

;; The first mistake stops the build, and out/ then stays as it was.
(define (build)
  (define found (map read-article (find-sources)))
  (define pages (sort found string<? #:key (λ (p) (string-append (page-date p) (page-url p)))))
  (define css
    (typeset! (find-all equation? (for/list ([p pages])
                                    (list (page-title p) (page-summary p) (page-body p))))))
  (delete-directory/files "out" #:must-exist? #f)
  (copy-directory/files "static" "out")
  (display-to-file css "out/typst.css")
  (write-page "" (front-page pages))
  (write-page "series/" (all-series-page pages))
  (write-page "articles/" (all-articles-page pages))
  (for ([p pages])
    (write-page (page-url p) (article-page p pages))
    (copy-own-files p))
  (printf "~a pages\n" (length pages)))

;; An article is text with Racket in it. Scribble's reader makes a list of strings and calls of it,
;; and these are evaluated where the words of language.rkt are defined.
(define-namespace-anchor here)
(define language (path->complete-path "language.rkt"))
(define (read-article source)
  (define (read-items in)
    (port-count-lines! in)
    (syntax->list (read-syntax-inside source in)))
  (define (value item)
    (define v (if (string? (syntax-e item)) (syntax-e item) (eval item)))
    (unless (void? v) (html v)) ; only to report here what cannot be shown
    v)
  (parameterize ([current-source source]
                 [last-numbers (make-hash)]
                 [current-namespace (namespace-anchor->empty-namespace here)])
    (namespace-require language)
    (with-handlers ([exn:fail? stop])
      (define items
        (for/list ([item (call-with-input-file source read-items)])
          (with-continuation-mark 'line (syntax-line item) (value item))))
      (make-page source (filter-not void? items))))) ; a definition is void

(define (make-page source items)
  (define-values (about body)
    (partition (λ (x) (memq (tag-of x) '(title date summary cover))) items))
  (define (text-of tag) (cond [(assq tag about) => cddr] [else '()]))
  (for ([tag '(title date)] #:unless (assq tag about))
    (error (format "the article has no @~a{...}" tag)))
  (define url (url-of source))
  (when (member url '("series/" "articles/"))
    (error (format "~a is the address of the list of all ~a" url url)))
  (unless (or (equal? (folder-of url) "") (article? (folder-of url)))
    (error "the folder of a series needs an index.scrbl with its title"))
  (page source url (text-of 'title) (first (text-of 'date)) (text-of 'summary) (text-of 'cover)
        (paragraphs body)))

;; Whatever goes wrong in an article is reported with its file and line.
(define (stop e)
  (define at (place (exn-continuation-marks e)))
  (raise-user-error
   (cond [(exn:srclocs? e) (exn-message e)] ; Racket has put file and line into it
         [(exn:fail:contract:variable? e)
          (format "~a: error: there is no @~a" at (exn:fail:contract:variable-id e))]
         [else (format "~a: error: ~a" at (exn-message e))])))

;; Addresses which start with / become relative, so that the site works in any folder.
(define (write-page url text)
  (define to-root (regexp-replace* #rx"[^/]+/" url "../")) ; "../../" for "a/b/"
  (define folder (string-append "out/" url))
  (make-directory* folder)
  (display-to-file (regexp-replace* #rx" (href|src)=\"/(?!/)" text (string-append " \\1=\"" to-root))
                   (string-append folder "index.html")))

;; Of the files beside an article, only those which it shows or links to are published.
(define (copy-own-files p)
  (define folder (path-only (page-source p)))
  (define (own-file? x)
    (match x
      [(list (or 'src 'href) (? relative-path? name)) (file-exists? (build-path folder name))]
      [_ #f]))
  (for ([name (remove-duplicates
               (append (page-cover p) (map second (find-all own-file? (page-body p)))))])
    (define copy (build-path "out" (page-url p) name))
    (make-parent-directory* copy)
    (copy-file (build-path folder name) copy)))

(module+ main (build))
