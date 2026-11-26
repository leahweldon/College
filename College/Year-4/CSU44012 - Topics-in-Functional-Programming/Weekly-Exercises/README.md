<sub>[← CSU44012 · Topics in Functional Programming](../README.md) · [Year 4](../../README.md)</sub>

# Weekly exercises

**CSU44012 · Topics in Functional Programming · Trinity College Dublin · Year 4 · 2024–25**  
**Haskell · Stack · Cabal**

Nine Haskell practicals.

These exercises trace a progression from parallel evaluation and recursive types to custom monads, rendering, interpreters and interactive user interfaces. Each directory is an independent exercise with its own source and, where available, Stack/Cabal configuration.

| Exercise | Main source | Focus |
|---|---|---|
| [01 · Parallel Quicksort](01-Parallel-Quicksort/README.md) | `app/Main.hs` | Evaluation forcing with `par` and `seq`; observed performance |
| [02 · Monad List](02-Monad-List/README.md) | `app/Main.hs` | `Functor`, `Applicative`, `Monad` for a custom list; a `Pair` applicative |
| [03 · Monad Exercises](03-Monad-Exercises/README.md) | `app/Main.hs` | `IO` sequencing, looping and collecting results |
| [04 · Tree Exercises](04-Tree-Exercises/README.md) | `app/Main.hs` | Recursive binary tree traversal and structural operations |
| [05 · Writer Monad](05-Writer-Monad/README.md) | `app/Main.hs` | Effect accumulation and monoidal logging |
| [06 · Shape DSL](06-Shape-DSL/README.md) | `src/Main.hs` | Drawing representations and raster output |
| [07 · Mandelbrot Fractals](07-Mandelbrot-Fractals/README.md) | `app/Main.hs` | Escape-time fractal generation |
| [08 · Monad-Transformer Interpreter](08-Monad-Transformer-Interpreter/README.md) | `src/InterpreterBase.lhs` | Combining reader, error, state and writer effects |
| [09 · Threepenny Calculator](09-Threepenny-Calculator/README.md) | `app/Main.hs` | Event-driven browser GUI |

Each exercise has its source and package configuration, and its README explains how to run it. The exercises use different Stack snapshots, so build each one separately.

---

<sub>[← Back to Topics in Functional Programming](../README.md) · [Year 4](../../README.md)</sub>
