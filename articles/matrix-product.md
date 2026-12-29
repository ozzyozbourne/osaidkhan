---
title: What a matrix product does
date: 2026-12-27
series: GPU programming
summary: A sample article: rows, columns, and why a GPU likes them.
---
This is a sample article. A matrix product is many small sums. Each entry is as simple as $a x + b y$,[^dot] and a GPU can work out
thousands of them at once.[^-order]

[^dot]: This is a dot product: $vec(a, b) dot vec(x, y)$. See
    [Strang's lectures](https://ocw.mit.edu/courses/18-06-linear-algebra-spring-2010/)
    for the *column* picture as well.

[^-order]: No entry needs another one, so they can be computed in any order.

$ mat(a, b; c, d) vec(x, y) = vec(a x + b y, c x + d y) $

Press an entry of the result to see which row and column it comes from.

<matmul-demo></matmul-demo>

## The general rule

For $A in RR^(m times n)$ and $B in RR^(n times p)$, the entry in row $i$ and column
$j$ of the product is

$ (A B)_(i j) = sum_(k=1)^n A_(i k) B_(k j). $

## The loop

```zig
// each (i, j) is independent of the others
for (0..m) |i| for (0..p) |j| {
    var sum: f32 = 0;
    for (0..n) |k| sum += a[i][k] * b[k][j];
    c[i][j] = sum;
}
```

The next part, [on workgroups](workgroups.md), gives this loop to a GPU.
