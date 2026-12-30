#lang racket/base
;; The HTML of articles and of the front page. An address with / in front is seen from the front page.
(require racket/list racket/match racket/string "html.rkt" "page.rkt")
(provide article-page front-page all-series-page all-articles-page)

(define (layout title . body)
  (define demos (remove-duplicates (map tag-of (find-all demo? body))))
  (string-append
   "<!DOCTYPE html>\n"
   (html
    `(html ([lang "en"])
       (head ()
         (meta ([charset "utf-8"]))
         (meta ([name "viewport"] [content "width=device-width, initial-scale=1"]))
         (title () ,(plain-text title))
         (link ([rel "stylesheet"] [href "/typst.css"]))
         (link ([rel "stylesheet"] [href "/style.css"]))
         ,(for/list ([d demos]) `(script ([type "module"] [src ,(format "/demos/~a.js" d)]))))
       (body ()
         (header ()
           (a ([class "logo"] [href "/index.html"]) (span () "osaid") "Khan")
           (a ([href "/index.html#articles"]) "Articles")
           (a ([href "https://github.com/ozzyozbourne"]) "GitHub"))
         ,body
         (footer ()
           "© 2026 Osaid Khan. Design inspired by "
           (a ([href "https://www.gingerbill.org"]) "gingerbill.org") "."))))))

(define (link-to p) `(a ([href ,(string-append "/" (page-url p))]) ,(page-title p)))

(define (article-list pages)
  `(ul ([class "articles"])
     ,(for/list ([p pages])
        `(li () ,(link-to p) (span () ,(page-summary p)) (span ([class "date"]) ,(page-date p))))))

;; An article, or the introduction of a series with the list of its parts
(define (article-page p pages) ; pages: oldest first
  (define series (series-of p pages))
  (match-define (list before ... (== p) after ...) (if series (parts-of series pages) (list p)))
  (define parts (parts-of p pages))
  (layout (page-title p)
          `(article ()
             ,(for/list ([file (page-cover p)]) `(img ([class "cover"] [src ,file] [alt ""])))
             (h1 () ,(page-title p))
             ,(if series
                  `(p ([class "series"]) "Part " ,(add1 (length before)) " of " ,(link-to series))
                  "")
             (p ([class "date"]) ,(page-date p))
             ,(page-body p))
          (if (pair? parts) (article-list parts) "")
          (if series
              `(nav ([class "parts"])
                 (span () ,(if (pair? before) (list "← " (link-to (last before))) ""))
                 (span () ,(if (pair? after) (list (link-to (first after)) " →") "")))
              "")))

;; Shown on the front page: what it is, the address, and the text of the link
(define contacts
  '(("Email" "mailto:khanosaid726@gmail.com" "khanosaid726@gmail.com")
    ("X" "https://x.com/ozzyk4600" "x.com/ozzyk4600")
    ("GitHub" "https://github.com/ozzyozbourne" "github.com/ozzyozbourne")
    ("LinkedIn" "https://www.linkedin.com/in/-osaid-khan/" "linkedin.com/in/-osaid-khan")))

;; The front page shows the newest of each, and links to the page with all of them.
(define (front-page pages)
  (define-values (series articles) (series-and-articles pages))
  (layout "osaidKhan"
          '(h2 () "Contact Info")
          `(dl ([class "contacts"])
             ,(for/list ([c contacts])
                (match-define (list name address text) c)
                `((dt () ,name ":") (dd () (a ([href ,address]) ,text)))))
          '(h2 () "Series")
          (newest 6 series (λ (some) (series-list some pages)) "/series/" "series")
          '(h2 ([id "articles"]) "Articles")
          (newest 5 articles articles-by-year "/articles/" "articles")))

(define (newest n items show address name)
  (if (> (length items) n)
      (list (show (take items n))
            `(p ([class "all"]) (a ([href ,address]) ,(format "All ~a ~a →" (length items) name))))
      (show items)))

(define (all-series-page pages)
  (define-values (series _) (series-and-articles pages))
  (layout "Series" '(h1 () "Series") (series-list series pages)))
(define (all-articles-page pages)
  (define-values (_ articles) (series-and-articles pages))
  (layout "Articles" '(h1 () "Articles") (articles-by-year articles)))

;; Newest first; a series is as new as its last part.
(define (series-and-articles pages)
  (define-values (series articles) (partition (λ (p) (pair? (parts-of p pages))) (reverse pages)))
  (define (last-date s) (page-date (last (parts-of s pages))))
  (values (sort series string>? #:key last-date) articles))

(define (year p) (substring (page-date p) 0 4))
(define (articles-by-year articles)
  (for/list ([group (group-by year articles)])
    (list `(h3 () ,(year (first group))) (article-list group))))

;; One line for each: its name, and "2 parts, 2026"
(define (series-list series pages)
  `(ul ([class "lines"])
     ,(for/list ([s series])
        (define parts (parts-of s pages))
        (define count (if (= (length parts) 1) "1 part" (format "~a parts" (length parts))))
        (define years (remove-duplicates (list (year (first parts)) (year (last parts)))))
        `(li () ,(link-to s) (span () ,count ", " ,(string-join years "–"))))))
