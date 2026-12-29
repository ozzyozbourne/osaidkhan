---
title: Workgroups
date: 2026-12-28
series: GPU programming
summary: A second sample: one invocation for each entry of the product.
---
In [the first part](matrix-product.md#the-loop), the two outer loops ran over entries
which do not depend on each other. On a GPU those loops disappear: the shader below
runs once for each entry.[^-demo]

[^-demo]: The demo again, this time in the margin.

    <matmul-demo></matmul-demo>

```wgsl
@compute @workgroup_size(8, 8)
fn main(@builtin(global_invocation_id) id: vec3u) {
    var sum = 0.0;
    for (var k = 0u; k < n; k++) {
        sum += a[id.y * n + k] * b[k * n + id.x];
    }
    c[id.y * n + id.x] = sum;
}
```

For $n times n$ matrices, with $n$ a multiple of 8, that is $(n\/8)^2$ workgroups:

| $n$ | Workgroups | Multiplications, $n^3$ |
|---|---|---|
| 64 | 64 | 262,144 |
| 512 | 4,096 | 134,217,728 |
