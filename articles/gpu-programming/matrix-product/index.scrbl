@title{What a matrix product does}
@date{2026-12-27}
@summary{A sample article: rows, columns, and why a GPU likes them.}

This is a sample article. A matrix product is many small sums. Each entry is as simple as
@${a x + b y},@note{This is a dot product: @${vec(a, b) dot vec(x, y)}. See
  @link["https://ocw.mit.edu/courses/18-06-linear-algebra-spring-2010/"]{Strang's lectures}
  for the @em{column} picture as well.}
and a GPU can work out thousands of them at
once.@aside{No entry needs another one, so they can be computed in any order.}

@eq{mat(a, b; c, d) vec(x, y) = vec(a x + b y, c x + d y)}

Press an entry of the result to see which row and column it comes from.

@demo{matmul}

@h2{The general rule}

For @${A in RR^(m times n)} and @${B in RR^(n times p)}, the entry in row @${i} and column
@${j} of the product is

@eq{(A B)_(i j) = sum_(k=1)^n A_(i k) B_(k j).}

A GPU does not go through the result entry by entry. It cuts it into tiles.@aside{
  @image["tiles.svg"]{A square of 16 tiles, with the first one filled in}
  A @${16 times 16} matrix in tiles of @${4 times 4}.}

@h2{The loop}

@zig|{
// each (i, j) is independent of the others
for (0..m) |i| for (0..p) |j| {
    var sum: f32 = 0;
    for (0..n) |k| sum += a[i][k] * b[k][j];
    c[i][j] = sum;
}
}|

The next part, @link["gpu-programming/workgroups"]{on workgroups}, gives this loop to a GPU.
