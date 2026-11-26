<sub>[← Weekly exercises](../README.md) · [CSU44012 · Topics in Functional Programming](../../README.md) · [Year 4](../../../README.md)</sub>

# Exercise 02 · A custom list monad and pair applicative

**Algebraic data types · Functors · Applicatives · Monads**

This exercise builds type-class instances for data structures rather than relying only on Haskell's built-in lists and tuples.

## Implementation

The [`app/Main.hs`](app/Main.hs) file defines:

- `List a`, a recursively constructed list with `Nil` and `Cons` constructors.
- `Functor List`, mapping a function over the custom list.
- `Applicative List`, applying a list of functions across a list of values.
- `Monad List`, using bind to concatenate the results of successive nondeterministic computations.
- `Pair a b`, with a `Functor` over its second component and an `Applicative` instance when the first component is a `Monoid`.

A small `main` program prints example computations, including a list-monad doubling example and an applicative function applied to a pair.

## Why it matters

These definitions make the relationship between *mapping*, *effectful application* and *sequencing* explicit. The pair example also shows why combining an additional context requires an identity and associative operation.

## Running the example

```bash
stack build
stack exec MonadList-exe
```


[Browse source](app/Main.hs)

---

<sub>[← Back to Weekly exercises](../README.md) · [Topics in Functional Programming](../../README.md) · [Year 4](../../../README.md)</sub>
