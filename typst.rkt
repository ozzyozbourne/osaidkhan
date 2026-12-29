#lang racket/base
;; Equations to MathML, all in one run of Typst.
(require racket/string racket/system)
(provide (struct-out equation) typeset!)

;; typst: "$x^2$"; place: "articles/a.scrbl:12"; mathml: filled in by typeset!
(struct equation (typst place [mathml #:auto #:mutable]) #:auto-value "")

;; Gives each equation its MathML and returns the stylesheet which Typst wants for it.
(define (typeset! equations)
  ;; Each equation is a string on a line of its own: a stray bracket cannot spoil the others,
  ;; and the line of an error tells which equation it was.
  (define input
    (string-append* "#import \"math.typ\"\n"
                    (for/list ([e equations])
                      (format "#html.elem(\"eq-x\", eval(~s, scope: dictionary(math)))\n"
                              (equation-typst e)))))
  (define html (run-typst input (cons "math.typ:1" (map equation-place equations))))
  (for ([e equations] [mathml (regexp-match* #rx"<eq-x>(.*?)</eq-x>" html #:match-select cadr)])
    (set-equation-mathml! e mathml))
  (string-append* (regexp-match* #rx"<style>(.*?)</style>" html #:match-select cadr)))

;; places: where each line of the input comes from, for the messages
(define (run-typst input places)
  (define typst (or (find-executable-path "typst") (raise-user-error "typst is not installed")))
  (define html (open-output-string))
  (define messages (open-output-string))
  (define ok?
    (parameterize ([current-input-port (open-input-string input)]
                   [current-output-port html]
                   [current-error-port messages])
      (system* typst "compile" "--features" "html" "--format" "html"
               "--diagnostic-format" "short" "-" "-")))
  (define (article-place _ line) (list-ref places (sub1 (string->number line))))
  (unless ok?
    (define errors
      (regexp-replace* #px"<stdin>:(\\d+):\\d+" (get-output-string messages) article-place))
    (raise-user-error ; without the warning which it always gives
     (string-trim (regexp-replace* #rx"warning: html export[^\n]*" errors ""))))
  (get-output-string html))
