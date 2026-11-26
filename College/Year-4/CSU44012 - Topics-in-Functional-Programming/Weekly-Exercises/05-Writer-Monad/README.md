<sub>[← Weekly exercises](../README.md) · [CSU44012 · Topics in Functional Programming](../../README.md) · [Year 4](../../../README.md)</sub>

# Exercise 05 · Writer monad and logging

**Effect accumulation · `Functor` · `Applicative` · `Monad` · `Monoid`**

This exercise constructs a Writer-style computation that carries a value together with a sequence of messages, then generalises the log representation using a monoidal constraint.

## Implementation

[`app/Main.hs`](app/Main.hs) contains two implementations:

1. `Writer a`, which pairs a result with a `[String]` log. Its applicative and monadic instances concatenate messages as computations are combined.
2. `WriterGen w a`, which permits any log type `w` supporting `Monoid`, using `mempty` and `mappend` instead of a fixed list type.

Both implementations include a `tell` operation and a short example that records two messages while producing a numeric result.

## Key idea

The output log is an explicit part of the computation's value. The monoidal version demonstrates how accumulation can be expressed abstractly, without requiring the underlying computation to perform printing or file IO.

## Running the example

```bash
stack build
stack exec WriterMonad-exe
```


[Browse source](app/Main.hs)

---

<sub>[← Back to Weekly exercises](../README.md) · [Topics in Functional Programming](../../README.md) · [Year 4](../../../README.md)</sub>
