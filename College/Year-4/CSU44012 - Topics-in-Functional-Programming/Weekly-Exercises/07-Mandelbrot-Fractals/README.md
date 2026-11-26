<sub>[← Weekly exercises](../README.md) · [CSU44012 · Topics in Functional Programming](../../README.md) · [Year 4](../../../README.md)</sub>

# Exercise 07 · Mandelbrot set rendering

**Complex numbers · Escape-time iteration · Pure image generation**

This practical renders the Mandelbrot set as an **800 × 600** grayscale PNG using Haskell's `Complex` numbers and JuicyPixels.

## Implementation

In [`app/Main.hs`](app/Main.hs):

- `mandelbrot` repeatedly applies `$z_{n+1} = z_n^2 + c$`, checking the magnitude against an escape threshold of two.
- The number of iterations, bounded at 255, determines the grayscale value.
- `mandelbrotImage` maps each image pixel onto a point in the complex plane and produces a `Pixel8` image.
- `main` saves the result as `mandelbrot.png`.

![Mandelbrot output](mandelbrot.png)

## Running the example

```bash
stack build
stack exec Week5Part4-exe
```

The output is a deterministic image for the configured viewport and iteration count. The exercise is a direct visual example of mapping a pure numerical function across an image grid.


[Browse source](app/Main.hs)

---

<sub>[← Back to Weekly exercises](../README.md) · [Topics in Functional Programming](../../README.md) · [Year 4](../../../README.md)</sub>
