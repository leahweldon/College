# Interpreter with Monad Transformers

**Language implementation · Error handling · State · Logging**

This exercise implements a small interpreter for arithmetic, boolean and imperative-style expressions. It composes several effects with **monad transformers** instead of embedding environment lookups, exceptions, mutable state and logging in one ad hoc structure.

## Implementation

The main implementation is the literate Haskell module [`src/InterpreterBase.lhs`](src/InterpreterBase.lhs). It defines:

- **Values and expressions:** integer and boolean values; arithmetic, comparisons, logical operators and variable lookup.
- **Statements:** assignment, branching, loops, printing, sequencing, guarded execution and no-op.
- **Execution context:** a `ReaderT` environment, `ExceptT` errors, `StateT` variable store and `WriterT` execution log.
- **Example program:** a countdown loop that updates a variable and records execution steps.

[`app/Main.hs`](app/Main.hs) runs the example program and prints its result, final store and execution log. [`Execution-Trace.png`](Execution-Trace.png) illustrates a recorded program run.

![Interpreter execution trace](Execution-Trace.png)

## Running the example

```bash
stack build
stack exec Week9Assignment-exe
```

The project also contains `src/InterpreterBase.hspp`, a preprocessing-related source artefact. The literate `.lhs` file is the clearest entry point for understanding the interpreter.

[Back to weekly exercises](../README.md)
