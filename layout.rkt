#lang racket/base
;; The HTML of articles and of the front page. An address with / in front is seen from the front page.
(require racket/list racket/match racket/string "html.rkt" "page.rkt")
(provide article-page front-page)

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
  '(("GitHub" "https://github.com/ozzyozbourne" "github.com/ozzyozbourne")))

(define (front-page pages)
  (define-values (series articles) (partition (λ (p) (pair? (parts-of p pages))) pages))
  (layout "osaidKhan"
          '(h2 () "Contact Info")
          `(dl ([class "contacts"])
             ,(for/list ([c contacts])
                (match-define (list name address text) c)
                `((dt () ,name ":") (dd () (a ([href ,address]) ,text)))))
          '(h2 () "Series")
          `(div ([class "cards"]) ,(for/list ([s series]) (card s (parts-of s pages))))
          '(h2 ([id "articles"]) "Articles")
          (for/list ([group (group-by year (reverse articles))])
            (list `(h3 () ,(year (first group))) (article-list group)))))

(define (year p) (substring (page-date p) 0 4))

;; A series on the front page: its name on its picture
(define (card series parts)
  (define address (string-append "/" (page-url series)))
  (define count (if (= (length parts) 1) "1 part" (format "~a parts" (length parts))))
  (define years (remove-duplicates (list (year (first parts)) (year (last parts)))))
  `(a ([href ,address])
     ,(for/list ([file (page-cover series)]) `(img ([src ,(string-append address file)] [alt ""])))
     (b () ,(page-title series))
     (span () "A series in " ,count ", " ,(string-join years "–"))))
