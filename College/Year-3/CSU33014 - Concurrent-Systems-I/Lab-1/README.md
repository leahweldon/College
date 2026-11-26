<sub>[← CSU33014 · Concurrent Systems I](../README.md) · [Year 3](../../README.md)</sub>

# Lab 1 · Vector programming with SSE

**CSU33014 · Concurrent Systems I · Trinity College Dublin · Year 3 · 2023–24**
**C · x86 SSE intrinsics · GCC**

Hand-vectorising C loops with x86 SSE intrinsics. Each exercise starts as a scalar loop, and I wrote the SSE version (`lab1_vectorized0` to `lab1_vectorized6`). The test harness runs both on random data and reports the difference.

## Exercises

Element-wise multiplication, a dot-product reduction, an element-wise rational function, conditional selection, complex-number multiplication, a byte-array copy, and a three-tap stencil (convolution).

## Running it

Needs GCC on an x86-64 machine:

```bash
make
./vec
```

Every vectorised routine matches its scalar version (difference `0.000000` for all seven; checked in 2026).

**Files:** `lab1-code.c` (scalar and SSE versions), `lab1-code.h` (declarations), `lab1-main.c` (test harness, provided by the course), `Makefile`.

---

<sub>[← Back to Concurrent Systems I](../README.md) · [Year 3](../../README.md)</sub>
