# Lab 1 - Vector Programming with SSE

Practical work on SIMD vectorisation in C using x86 SSE intrinsics for scalar-to-vector transformations. The preserved starter harness compares scalar implementations with corresponding vectorised routines (`lab1_vectorized0` through `lab1_vectorized6`).

## Exercises

The source covers vectorised element-wise multiplication, dot-product reduction, rational element-wise transformation, conditional selection, complex-number multiplication, byte-array copying, and a three-tap stencil/convolution.

## Run

Requires GCC on an x86/x86-64 system with SSE support:

```bash
make
./vec
```

The original test harness uses random input data and reports differences for each routine. 

**Files:** `lab1-code.c` (scalar and vector versions), `lab1-code.h` (declarations), `lab1-main.c` (test harness), `Makefile` (build recipe). The generated `vec` executable is intentionally excluded.
