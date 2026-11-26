<sub>[← Weekly exercises](../README.md) · [CSU44012 · Topics in Functional Programming](../../README.md) · [Year 4](../../../README.md)</sub>

# Exercise 06 · Shape DSL and raster rendering

**Compositional graphics · Coordinate transformations · Image generation**

This practical explores the relationship between a declarative shape representation and an image renderer. The executable defines a drawing expression and writes it as a PNG file.

## Implementation

| File | Role |
|---|---|
| [`src/Main.hs`](src/Main.hs) | Declares the sample drawing and invokes `render` |
| [`src/Shapes.hs`](src/Shapes.hs) | Shape and transformation representations |
| [`src/Render.hs`](src/Render.hs) | Image sampling and raster generation with JuicyPixels |
| [`output.png`](output.png) | The rendered example |

![Rendered shape from the exercise](output.png)

The current `exampleDrawing` scales a circle by two independent factors before rendering. This illustrates how a transformation can be represented as data and interpreted at the pixel level.

## Credit

The package is built on the **ShapeExample2** teaching code by **Glenn Strong**; his author and copyright details are in [`ShapeExample2.cabal`](ShapeExample2.cabal) and [`LICENSE`](LICENSE).

## Running the example

The Cabal package defines the `ShapeExample2` executable. With a compatible Haskell environment, use the configuration in this directory to build and run it; execution writes `output.png` in the current working directory.

For the more developed application built around these graphics concepts, see the standalone [Haskell Image Server](https://github.com/leahweldon/Haskell-Image-Server).

---

<sub>[← Back to Weekly exercises](../README.md) · [Topics in Functional Programming](../../README.md) · [Year 4](../../../README.md)</sub>
