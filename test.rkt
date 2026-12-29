#lang racket/base
;; raco test test.rkt
(require racket/file rackunit "build.rkt" "html.rkt" (prefix-in a: "language.rkt"))

(check-equal? (html '(p () "a < b, \"so\" it's -- " (code () "\"x\" -- y")))
              "<p>a &lt; b, “so” it’s – <code>&quot;x&quot; -- y</code></p>")
(check-equal? (a:paragraphs '("a" "\n" "b" "\n" "\n" (h2 () "c") "\n" "d"))
              '((p () "a" "\n" "b") (h2 () "c") (p () "\n" "d")))
(check-equal? (a:table "n | " '(em () "m") "\n" "1 | 2")
              '(table () (tr () (th () "n ") (th () " " (em () "m"))) (tr () (td () "1 ") (td () " 2"))))
(check-equal? (colour '("for") "for (0..n) // x")
              '("" (span ([class "kw"]) "for") " (" (span ([class "nu"]) "0") "..n) "
                (span ([class "co"]) "// x") ""))

;; Builds a site of one article, x.scrbl, whose third line is `text`; it must stop with `message`.
(define (check-mistake text message)
  (parameterize ([current-directory (make-temporary-directory)])
    (make-directory "articles")
    (display-to-file "" "math.typ")
    (display-to-file (string-append "@title{T}\n@date{2026-12-29}\n" text) "articles/x.scrbl")
    (check-exn (λ (e) (check-regexp-match message (exn-message e))) build)
    (check-false (directory-exists? "out"))
    (delete-directory/files (current-directory))))

(check-mistake "@nota{x}" #rx"^articles/x.scrbl:3: error: there is no @nota$")
(check-mistake "@em{\n@image[\"a.svg\"]{x}}" #rx"^articles/x.scrbl:4: error: there is no picture a.svg$")
(check-mistake "@link[\"y\"]{x}" #rx"^articles/x.scrbl:3: error: there is no article or file y$")
(check-mistake "@demo{y}" #rx"^articles/x.scrbl:3: error: there is no static/demos/y-demo.js$")
(check-mistake "@${zork}" #rx"^articles/x.scrbl:3: error: unknown variable: zork$")
(check-mistake "@em" #rx"^articles/x.scrbl:3: error: @em needs its {...}$")
(check-mistake "@(list 'em \"x\")" #rx"^articles/x.scrbl:3: error: this cannot be shown in a page: em$")
(check-mistake "@(car 5)" #rx"^articles/x.scrbl:3: error: car: contract violation")
(check-mistake "@em{x" #rx"articles/x.scrbl:3:.*missing closing")
