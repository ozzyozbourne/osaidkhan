#lang racket/base
;; What the other files share: pages, how they form series, and the place of a mistake.
(require racket/file racket/path)
(provide (all-defined-out))

;; An article which has been read. source: "articles/a/b.scrbl"; url: "a/b/"; date: "2026-12-29";
;; title, summary and body: lists of text, equations and elements such as '(em () "x");
;; cover: '() or a list with the name of a picture beside the article
(struct page (source url title date summary cover body))

;; articles/a.scrbl and articles/a/index.scrbl are both the page a/.
(define (find-sources)
  (map path->string (find-files (λ (p) (path-has-extension? p #".scrbl")) "articles")))
(define (url-of source)
  (string-append (cadr (regexp-match #rx"^articles/(.*?)(/index)?[.]scrbl$" source)) "/"))
(define (article? url) (member url (map url-of (find-sources))))

;; A page in the folder of another page is a part of that series.
(define (folder-of url) (regexp-replace #rx"[^/]+/$" url "")) ; "a/" for "a/b/", and "" for "a/"
(define (parts-of series pages)
  (for/list ([p pages] #:when (equal? (folder-of (page-url p)) (page-url series))) p))
(define (series-of p pages) ; or #f
  (for/first ([s pages] #:when (equal? (page-url s) (folder-of (page-url p)))) s))

;; "articles/a/b.scrbl:12", for mistakes: build.rkt sets the file, and language.rkt leaves the line
;; of each call in a continuation mark.
(define current-source (make-parameter #f))
(define last-numbers (make-parameter (make-hash))) ; of notes and so on; new for each article
(define (place [marks (current-continuation-marks)])
  (format "~a:~a" (current-source) (continuation-mark-set-first marks 'line 1)))
