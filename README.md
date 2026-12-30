# osaidkhan
My Portfolio

Articles in the style of [Edward Tufte](https://edwardtufte.github.io/tufte-css/), and the
small static site generator which builds them. The generator is written in Racket. An
article is text with commands such as `@note{...}`, and each command is a Racket function.
Equations are turned into MathML by [Typst](https://typst.app).

## Use

It needs [Racket](https://download.racket-lang.org) 9.4 and Typst 0.15.1. The full Racket
has everything; Minimal Racket also needs
`raco pkg install at-exp-lib web-server-lib rackunit-lib compiler-lib`.

```sh
racket -y build.rkt   # build the site into out/
racket -y serve.rkt   # preview at http://localhost:8137, reloads on each change
raco test test.rkt
```

`out/` is emptied by each build. A push to `master` publishes the site
(`.github/workflows/pages.yml`).

## Write

```text
@title{What a matrix product does}
@date{2026-12-27}
@summary{Shown on the front page.}

A sum like @${a x + b y},@note{A numbered note in the margin.} and a remark.@aside{One
without a number.}

@eq{mat(a, b; c, d) vec(x, y) = vec(a x + b y, c x + d y)}

@demo{matmul}
```

- `@title` and `@date` are required. A blank line starts a new paragraph.
- `@${x}` is an equation in the line, `@eq{x}` one on a line of its own.
- `@link["gpu-programming/workgroups"]{text}` links to an article, `@link["https://..."]{text}`
  to another site, and `@image["tiles.svg"]{description}` shows a file beside the article.
- `@cover["cover.jpg"]` puts a wide picture above the title, as on the page of a series.
- `@zig|{...}|`, `@wgsl|{...}|` and `@text|{...}|` are blocks of code.
- An at sign is written `@"@"`.

`articles/features/index.scrbl` uses every feature.

## Arrange

```text
articles/
  features/index.scrbl          /features/, an article with its own files
  features/tiles.svg
  gpu-programming/index.scrbl   /gpu-programming/, the title and introduction of a series
  gpu-programming/workgroups.scrbl    /gpu-programming/workgroups/, a part of it
```

`a.scrbl` and `a/index.scrbl` are the same page. The parts of a series are in order of date.
The front page lists the newest six series and five articles; `/series/` and `/articles/`
list all. A file beside an article is published only if the article shows it or links to it.

## Add a command

Write a function in `language.rkt`, or in one article with `@(define ...)`:

```racket
(define (warning . body)                          ; @warning{...}
  (apply aside `(strong () "Careful: ") body))
```

- It takes the text between the braces and returns an element: a list with the tag, the
  attributes (`()` for none) and what is inside.
- `(error "what is wrong")` stops the build; the file and line are added.
- `(next-number! 'theorem)` counts from 1 in each article.
- An element which stands by itself, not in a paragraph, needs its tag in `block-tags`.
- Another coloured language is one line: `(define js (listing "const let function"))`.
- A demo needs no function: `@demo{x}` loads `static/demos/x-demo.js`, a custom element.

## Files

| | |
|---|---|
| `articles/` | the articles |
| `static/` | shared files, copied as they are: styles, fonts, demos |
| `math.typ` | Typst notation shared by all equations |
| `language.rkt` | the commands of articles |
| `layout.rkt` | the HTML around an article, the front page with your contacts, and the footer |
| `build.rkt` | reads the articles, writes the site |
| `html.rkt` | elements to HTML, quotes, code colours |
| `typst.rkt` | all equations in one run of Typst |
| `page.rkt` | what a page and a series are |
| `serve.rkt` | the preview |

Two things are unusual. Articles are run as code, so build only those you trust. And `call`
in `language.rkt` replaces Racket's function call by one which remembers its line, so that a
mistake is reported where it is.

`static/vendor/three.module.min.js` is three.js 0.188.0, made smaller with
`esbuild three.module.js --bundle --minify --format=esm`. The licences of the fonts and of
three.js are beside them.
