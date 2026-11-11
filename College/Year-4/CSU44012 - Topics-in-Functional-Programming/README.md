# CSU44012 - Topics in Functional Programming

**Trinity College Dublin · Computer Science · Year 4 · 2024–2025**  
**Language:** Haskell · **Tooling:** GHC, Stack and Cabal

Topics in Functional Programming brought together abstract functional-programming concepts and practical systems development. The coursework spans **parallel evaluation, custom monads, recursive data structures, effect handling, graphical domain-specific languages, interpreters and interactive web applications**.

The work is organised into two major projects, nine practical exercise folders and a research engagement essay. Both major projects have dedicated repositories containing their Haskell implementations, build instructions, tests and visual demonstrations; this module includes their academic reports and an overview of the remaining coursework.

## Featured projects

### 01 · Haskell Image Server

[**View project**](https://github.com/leahweldon/Haskell-Image-Server) · [Technical README](https://github.com/leahweldon/Haskell-Image-Server#readme) · [Project report](Projects/Reports/Image-Server-Report.pdf)

An embedded **drawing domain-specific language (eDSL)** that represents geometric scenes as composable Haskell values. A raster rendering engine interprets shapes, affine transformations and layered colour as PNG images, while a **Scotty** web application presents the results in a browser gallery.

The implementation demonstrates separation between the *description* of a drawing and its *interpretation*: a pure model of geometry can be transformed and composed independently of rendering or HTTP presentation. The standalone repository includes geometry and PNG-generation tests, with a successful [GitHub Actions build](https://github.com/leahweldon/Haskell-Image-Server/actions).

| Circle | Polygon | Sheared rectangle |
|:---:|:---:|:---:|
| ![Rendered circle](Projects/Previews/image-server-circle.png) | ![Rendered polygon](Projects/Previews/image-server-polygon.png) | ![Sheared rectangle](Projects/Previews/image-server-shearedRectangle.png) |

**Key technologies:** Haskell · JuicyPixels · Scotty · Blaze HTML · affine transformations · alpha compositing.

### 02 · Minesweeper-o-Matic

[**View project**](https://github.com/leahweldon/Minesweeper-o-Matic) · [Game logic](https://github.com/leahweldon/Minesweeper-o-Matic/blob/main/src/Mine.hs) · [Project report](Projects/Reports/Minesweeper-o-Matic-Report.pdf)

A browser-based implementation of Minesweeper built with **Haskell and Threepenny GUI**. The game combines a functional board model with configurable dimensions and mine counts, recursive revelation of empty regions, flags, win/loss detection and an automated move assistant.

The move assistant examines information revealed to the player, applying local numerical constraints and relationships between neighbouring cells to identify possible actions. When a deduction is unavailable, it can make a guess. The interface uses SVG graphics and a distinctive pink visual theme.

| Welcome screen | Game board |
|:---:|:---:|
| ![Minesweeper welcome screen](Projects/Previews/minesweeper-welcome-screen.png) | ![Minesweeper gameplay](Projects/Previews/minesweeper-game-board.png) |

**Key technologies:** Haskell · Threepenny GUI · SVG · recursive algorithms · constraint-based inference.

The complete applications, rather than duplicate code snapshots, are maintained in the linked repositories. See [Projects](Projects/README.md) for their respective academic reports and previews.

## Weekly programming exercises

Nine focused Haskell exercises develop the concepts used across the module. Each folder contains its implementation, available build configuration and a short technical guide.

| Exercise | Technical focus | Files |
|---|---|---|
| **01** | Parallel quicksort, evaluation forcing, runtime and garbage-collection observations | [Parallel Quicksort](Weekly-Exercises/01-Parallel-Quicksort/README.md) |
| **02** | Custom list monad and a monoidal `Pair` applicative | [Monad List](Weekly-Exercises/02-Monad-List/README.md) |
| **03** | Sequencing IO actions, repetition and collecting results | [Monad Exercises](Weekly-Exercises/03-Monad-Exercises/README.md) |
| **04** | Algebraic tree representation, recursive counting, depth and flattening | [Tree Exercises](Weekly-Exercises/04-Tree-Exercises/README.md) |
| **05** | A Writer monad and generalised monoidal logging | [Writer Monad](Weekly-Exercises/05-Writer-Monad/README.md) |
| **06** | Shape descriptions and image rendering | [Shape DSL](Weekly-Exercises/06-Shape-DSL/README.md) |
| **07** | Escape-time Mandelbrot rendering with complex numbers | [Mandelbrot Fractals](Weekly-Exercises/07-Mandelbrot-Fractals/README.md) |
| **08** | A small interpreter using Reader, Except, State and Writer effects | [Monad-Transformer Interpreter](Weekly-Exercises/08-Monad-Transformer-Interpreter/README.md) |
| **09** | Event-driven calculator interface with Threepenny GUI | [Threepenny Calculator](Weekly-Exercises/09-Threepenny-Calculator/README.md) |

See the [weekly exercise index](Weekly-Exercises/README.md) for more information about the source layout and how the exercises run independently.

## Parallelism and performance

The [Week 1 report](Weekly-Exercises/01-Parallel-Quicksort/Week-01-Parallelism-Report.pdf) investigates the interaction between Haskell's lazy evaluation and explicit parallelism. It compares a quicksort expression using `par` with a variant that forces evaluation of list elements using `seq` before parallel work is requested.

The recorded measurements illustrate a trade-off: forcing evaluation reduced mutator time in that experiment but increased garbage-collection time and reduced the reported productivity percentage. The figures are observations from the original exercise, not general performance claims about Haskell or a reproducible benchmark suite.

## Research engagement

**[Free Delivery — Research Engagement Essay](Research-Engagement/Free-Delivery-Research-Essay.pdf)**

A critical response to Jeremy Gibbons' *Free Delivery (Functional Pearl)* (2016), examining how free applicative structures can describe independent remote operations for later interpretation and batching. The essay considers effect composition, parallel execution, network round trips and the tension between elegant abstractions and production-system complexity.

[Read about the research topic](Research-Engagement/README.md).

## Running the coursework

The two main projects are independently buildable Haskell applications with detailed setup instructions:

- **[Haskell Image Server — build, run and test](https://github.com/leahweldon/Haskell-Image-Server#build-and-run)**
- **[Minesweeper-o-Matic — build, run and test](https://github.com/leahweldon/Minesweeper-o-Matic#build-and-run)**

The weekly exercises are separate Stack/Cabal projects rather than a single combined application. For a typical exercise containing `package.yaml` and `stack.yaml`, enter its directory and use:

```bash
stack build
stack exec <executable-name>
```

The executable name is listed in that exercise's README or `package.yaml`. Some exercises use historical dependency snapshots or interactive terminal input; the weekly projects have not been individually verified against a current toolchain. The smaller weekly exercises are demonstrations rather than comprehensive test suites.

## Repository contents

```text
CSU44012 - Topics-in-Functional-Programming/
├── README.md
├── Projects/
│   ├── README.md
│   ├── Reports/                 # Two project reports
│   └── Previews/                # Screenshots and rendered examples
├── Weekly-Exercises/
│   ├── README.md
│   ├── 01-Parallel-Quicksort/
│   ├── 02-Monad-List/
│   ├── 03-Monad-Exercises/
│   ├── 04-Tree-Exercises/
│   ├── 05-Writer-Monad/
│   ├── 06-Shape-DSL/
│   ├── 07-Mandelbrot-Fractals/
│   ├── 08-Monad-Transformer-Interpreter/
│   └── 09-Threepenny-Calculator/
├── Research-Engagement/
│   ├── README.md
│   └── Free-Delivery-Research-Essay.pdf
└── PROVENANCE.md
```

## Academic context

This work was completed for **CSU44012 - Topics in Functional Programming** during the fourth year of Computer Science at Trinity College Dublin, in the **2024–2025 academic year**. The repository distinguishes my coursework and reports from reusable Haskell tooling and teaching material where applicable.

For source attribution and project ownership, see [Academic provenance](PROVENANCE.md).
