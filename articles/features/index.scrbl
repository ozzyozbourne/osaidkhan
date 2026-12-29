@title{Everything this site can do}
@date{2026-12-29}
@summary{Sidenotes, equations, code, tables, pictures, and demos which run on the GPU.}

This page uses every feature of the generator, with the source next to most of them. An
article is plain text with commands which start with an at sign. Text can be @em{slanted},
@strong{strong}, @s{struck out} or @code{code}, and "quotes" -- and dashes -- are set
properly.

@h2{Notes in the margin}

A numbered note stands beside the line which mentions it.@note{Like this one, about
@${e^(i pi) + 1 = 0}. The idea is
@link["https://edwardtufte.github.io/tufte-css/"]{Edward Tufte's}.} A note can also go
without a number,@aside{This one has no number.} and either kind can hold links, code and
equations. On a phone, tap the number or the sign to open one.

@text|{
A numbered note.@note{Like this one, about @${e^(i pi) + 1 = 0}.}
One without a number.@aside{This one has no number.}
}|

@h2{Equations}

Equations are written in Typst and sent to the browser as MathML, so no script is needed to
show them. An equation can stay in the line, like @${x^2 + y_i}, which is written
@code|{@${x^2 + y_i}}|. Or it gets a line of its own:

@text|{
@eq{integral_(-infinity)^infinity e^(-x^2) dif x = sqrt(pi)}
}|

@eq{integral_(-infinity)^infinity e^(-x^2) dif x = sqrt(pi)}

Einstein's field equations:

@text|{
@eq{
  R_(mu nu) - 1/2 R g_(mu nu) + Lambda g_(mu nu)
    = (8 pi G)/c^4 T_(mu nu)
}
}|

@eq{
  R_(mu nu) - 1/2 R g_(mu nu) + Lambda g_(mu nu)
    = (8 pi G)/c^4 T_(mu nu)
}

An equation can have several lines and cases:

@eq{abs(x) = cases(x & "if" x >= 0, -x & "if" x < 0)}

Notation which is used often goes into @code{math.typ}. There, @code{pd} is defined for
partial derivatives, so that @code|{@${pd(u, t)}}| gives the left side of the heat equation:

@eq{pd(u, t) = alpha pd(""^2 u, x^2)}

@h2{Demos}

A demo is one JavaScript file which defines a tag of the same name. The file is loaded only
on pages which use it.

@text|{
@demo{matmul}
}|

@demo{matmul}

@h3{Three.js}

Each box is one multiplication in the product of two @${4 times 4} matrices. The four big
red ones add up to one entry of the result.@aside{Drag the cube to turn it.}

@demo{cube}

@h3{WebGPU}

This is a WGSL shader, run directly through WebGPU. It is drawn only while it is on the
screen, and a browser without WebGPU gets a sentence in its place.

@demo{shader}

@h3{In the margin}

Small demos fit beside the text as well.@aside{Press an entry of the result. @demo{matmul}}

@h2{Code}

Zig and WGSL are coloured when the site is built.

@zig|{
const std = @import("std");

pub fn main() void {
    std.debug.print("{d}\n", .{6 * 7}); // 42
}
}|

@h2{Tables, lists and pictures}

Tables can hold equations:

@table{
  Operation           | Multiplications | For @${n = 1024}
  Dot product         | @${n}           | 1,024
  Matrix times vector | @${n^2}         | 1,048,576
  Matrix times matrix | @${n^3}         | 1,073,741,824
}

Pictures go in the text or in the margin.@aside{
  @image["tiles.svg"]{A square of 16 tiles, with the first one filled in}
  A @${16 times 16} matrix in tiles of @${4 times 4}.}

@ol{
  @li{Lists can be numbered.}
  @li{They can also
    @ul{
      @li{be nested,}
      @li{like this.}
    }}
}

@blockquote{And a quotation looks like this.}

@h2{Racket}

An article can hold any Racket code, so it can define its own words:

@text|{
@(define (powers x) (for/list ([n 5]) (list ($ x "^" (number->string n)) " ")))
@powers{x}
}|

@(define (powers x) (for/list ([n 5]) (list ($ x "^" (number->string n)) " ")))
@powers{x}

@h2{Series and links}

Articles in the same folder are a series, numbered by date and linked to each other:
@link["gpu-programming/matrix-product"]{What a matrix product does} is the first part of a
sample series. A link to an article which does not exist stops the build, and so do a missing
picture, a missing demo, an unknown word and a mistake in an equation. The message has the
file and the line:

@text|{
articles/a.scrbl:12: error: unknown variable: zork
}|
