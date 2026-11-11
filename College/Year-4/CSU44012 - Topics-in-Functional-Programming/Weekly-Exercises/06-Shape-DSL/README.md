# Shape DSL and Raster Rendering

**Compositional graphics · Coordinate transformations · Image generation**

This practical explores the relationship between a declarative shape representation and an image renderer. The executable defines a drawing expression and writes it as a PNG file.

## Implementation

| File | Role |
|---|---|
| [`src/Main.hs`](src/Main.hs) | Declares the sample drawing and invokes `render` |
| [`src/Shapes.hs`](src/Shapes.hs) | Shape and transformation representations |
| [`src/Render.hs`](src/Render.hs) | Image sampling and raster generation with JuicyPixels |
| [`output.png`](output.png) | Preserved rendered example |

![Rendered shape from the exercise](output.png)

The current `exampleDrawing` scales a circle by two independent factors before rendering. This illustrates how a transformation can be represented as data and interpreted at the pixel level.

## Teaching source

The package retains the **ShapeExample2** course scaffold by **Glenn Strong**, including the author and copyright information in [`ShapeExample2.cabal`](ShapeExample2.cabal) and its accompanying [`LICENSE`](LICENSE). The exercise records work with that teaching implementation; it is not presented as an independently authored graphics library.

## Running the example

The Cabal package defines the `ShapeExample2` executable. With a compatible Haskell environment, use the configuration in this directory to build and run it; execution writes `output.png` in the current working directory.

For the more developed application built around these graphics concepts, see the standalone [Haskell Image Server](https://github.com/leahweldon/Haskell-Image-Server).

[Back to weekly exercises](../README.md)
