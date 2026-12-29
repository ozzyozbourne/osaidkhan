---
title: Everything this site can do
date: 2026-12-29
summary: Sidenotes, equations, code, tables, pictures, and demos which run on the GPU.
---
This page uses every feature of the generator, with the source next to most of them.
Articles are Markdown files. Text can be *slanted*, **strong**, ~~struck out~~ or
`code`, and "quotes" -- and dashes -- are set properly.

## Notes in the margin

A numbered note stands beside the line which mentions it.[^note] A note can also go
without a number,[^-quiet] and either kind can hold links, code and equations. On a
phone, tap the number or the sign to open one.

[^note]: Like this one, about $e^(i pi) + 1 = 0$. The idea is
    [Edward Tufte's](https://edwardtufte.github.io/tufte-css/).

[^-quiet]: This one has no number.

```markdown
A numbered note.[^note] One without a number.[^-quiet]

[^note]: Like this one, about $e^(i pi) + 1 = 0$.

[^-quiet]: This one has no number.
```

## Equations

Equations are written in Typst and sent to the browser as MathML, so no script is
needed to show them. Without spaces inside the dollars an equation stays in the line,
like $x^2 + y_i$. With spaces it gets a line of its own:

```typst
$ integral_(-infinity)^infinity e^(-x^2) dif x = sqrt(pi) $
```

$ integral_(-infinity)^infinity e^(-x^2) dif x = sqrt(pi) $

Einstein's field equations:

```typst
$ R_(mu nu) - 1/2 R g_(mu nu) + Lambda g_(mu nu)
    = (8 pi G)/c^4 T_(mu nu) $
```

$ R_(mu nu) - 1/2 R g_(mu nu) + Lambda g_(mu nu) = (8 pi G)/c^4 T_(mu nu) $

An equation can have several lines and cases:

$ abs(x) = cases(x & "if" x >= 0, -x & "if" x < 0) $

Notation which is used often goes into `math.typ`. There, `pd` is defined for partial
derivatives, so that `$pd(u, t)$` gives the left side of the heat equation:

$ pd(u, t) = alpha pd(""^2 u, x^2) $

## Demos

A demo is a tag of your own and one JavaScript file with the same name. The file is
loaded only on pages which use it.

```html
<matmul-demo></matmul-demo>
```

<matmul-demo></matmul-demo>

### Three.js

Each box is one multiplication in the product of two $4 times 4$ matrices. The four
big red ones add up to one entry of the result.[^-drag]

[^-drag]: Drag the cube to turn it.

<cube-demo></cube-demo>

### WebGPU

This is a WGSL shader, run directly through WebGPU. It is drawn only while it is on
the screen, and a browser without WebGPU gets a sentence in its place.

<shader-demo></shader-demo>

### In the margin

Small demos fit beside the text as well.[^-small]

[^-small]: Press an entry of the result.

    <matmul-demo></matmul-demo>

## Code

Zig, C, C++, CUDA, GLSL, HLSL, WGSL and Metal are coloured when the site is built.

```zig
const std = @import("std");

pub fn main() void {
    std.debug.print("{d}\n", .{6 * 7}); // 42
}
```

## Tables, lists and pictures

Tables can hold equations:

| Operation | Multiplications | For $n = 1024$ |
|---|---|---|
| Dot product | $n$ | 1,024 |
| Matrix times vector | $n^2$ | 1,048,576 |
| Matrix times matrix | $n^3$ | 1,073,741,824 |

Pictures go in the text or in the margin.[^-tiles]

[^-tiles]: ![A square of 16 tiles, with the first one filled in](tiles.svg)
    A $16 times 16$ matrix in tiles of $4 times 4$.

1. Lists can be numbered.
2. They can also
   - be nested,
   - like this.

> And a quotation looks like this.

## Series and links

Articles with the same `series` are numbered by date and linked to each other:
[What a matrix product does](matrix-product.md) is the first part of a sample series.
A link to an article which does not exist stops the build, and so do a missing note, a
missing picture and a mistake in an equation. The message has the file and the line:

```text
articles/a.md:12:10: error: typst: unknown variable: zork
```
