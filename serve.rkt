#lang racket/base
;; racket -y serve.rkt: a preview at http://localhost:8137/. It runs build.rkt again when a file
;; changes; an open page then reloads, or shows the mistake.
(require file/glob net/url racket/file racket/system
         web-server/http web-server/servlet-env "html.rkt")

(define version 0)  ; how often the site has been built
(define mistake #f) ; what the last build complained about

;; A new process each time, so that changes to the .rkt files count as well
(define (build!)
  (define messages (open-output-string))
  (define ok?
    (parameterize ([current-error-port messages])
      (system* (find-executable-path "racket") "-y" "build.rkt")))
  (eprintf "~a" (get-output-string messages))
  (set! mistake (if ok? #f (get-output-string messages)))
  (set! version (add1 version)))

(define (snapshot)
  (with-handlers ([exn:fail? exn-message]) ; an editor may just be replacing a file
    (for/list ([f (glob '("articles/**" "static/**" "*.rkt" "*.typ"))])
      (cons f (hash-ref (file-or-directory-stat f) 'modify-time-nanoseconds)))))

(define (watch before)
  (define now (snapshot))
  (unless (equal? now before) (build!))
  (sleep 0.2)
  (watch now))

;; Put before each page: ask for the version of the site, and reload when it has changed.
(define reload "<!DOCTYPE html><script>setInterval(async () => {
  const now = await fetch('/version').then(r => r.text()).catch(() => '~a');
  if (now !== '~a') location.reload(); }, 300)</script>")

(define (page-text path)
  (define file (string-append "out" path "index.html"))
  (cond [mistake (html `(pre ([style "white-space: pre-wrap"]) ,mistake))]
        [(file-exists? file) (file->string file)]
        [else "There is no such page."]))

(define (respond request)
  (define path (regexp-replace #rx"index.html$" (url->string (request-uri request)) ""))
  (define text
    (if (equal? path "/version")
        (number->string version)
        (string-append (format reload version version) (page-text path))))
  (response/output (λ (out) (write-string text out)) #:mime-type #"text/html; charset=utf-8"))

(void (thread (λ () (watch #f)))) ; builds at once
(printf "http://localhost:8137/\n")
(serve/servlet respond #:servlet-regexp #rx"/(index.html|version)?$" ; other files come from out/
               #:extra-files-paths (list (path->complete-path "out"))
               #:servlet-current-directory (current-directory)
               #:port 8137 #:command-line? #t)
