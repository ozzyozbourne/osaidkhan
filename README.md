# osaidkhan
My Portfolio

Articles in the style of [Edward Tufte](https://edwardtufte.github.io/tufte-css/), and the
small static site generator which builds them. The generator is written in Zig. Markdown is
read by [cmark-gfm](https://github.com/github/cmark-gfm), and equations are turned into
MathML by [Typst](https://typst.app).

## Use

It needs Zig 0.17.1 and Typst 0.15.1.

```sh
zig build run            # build the site into out/
zig build run -- serve   # preview at http://localhost:8137, reloads on each change
zig build test
```

`out/` is emptied by each build. A push to `master` publishes the site
(`.github/workflows/pages.yml`).

## Write

An article is a file in `articles/`; its name becomes the address.

```markdown
---
title: What a matrix product does
date: 2026-12-28
series: GPU programming
summary: Shown on the front page.
draft: true
---
A sum like $a x + b y$,[^dot] and a remark.[^-aside]

[^dot]: A numbered note in the margin.

[^-aside]: One without a number.

$ mat(a, b; c, d) vec(x, y) = vec(a x + b y, c x + d y) $

<matmul-demo></matmul-demo>
```

- Only `title` is required. Drafts appear in the preview but are not published.
- `$x$` is in the line, `$ x $` on a line of its own, and `\$` is a dollar sign.
- `[text](other-article.md)` links to another article.
- Notes cannot hold lists, quotations or tables.

`articles/features.md` uses every feature.

## Files

| | |
|---|---|
| `articles/` | the articles |
| `layouts/` | the HTML around them, with `{{names}}` to fill in |
| `static/` | copied as it is: styles, fonts, pictures |
| `static/demos/x-demo.js` | the script for `<x-demo>`, a custom element |
| `math.typ` | Typst notation shared by all equations |
| `src/` | the generator; the name of the site is at the top of `main.zig` |
| `vendor/cmark-gfm/` | the Markdown parser, release 0.29.0.gfm.14 |

`static/vendor/three.module.min.js` is three.js 0.188.0, made smaller with
`esbuild three.module.js --bundle --minify --format=esm`. The licences of the fonts and of
three.js are beside them.

## Update cmark-gfm

Copy the `.c`, `.h` and `.inc` files of a release from its `src/` and `extensions/` into
`vendor/cmark-gfm/`, without `main.c`. Four small headers there are not from the release:
`config.h`, `cmark-gfm_export.h` and `cmark-gfm_version.h`, which CMake would write, and
`bindings.h`. If the release has new `.c` files, add them to the list in `build.zig`. Then
make `src/c.zig` again:

```sh
zig translate-c -lc -Ivendor/cmark-gfm vendor/cmark-gfm/bindings.h > src/c.zig
```
