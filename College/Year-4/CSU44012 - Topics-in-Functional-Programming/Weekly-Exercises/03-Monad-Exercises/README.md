<sub>[← Weekly exercises](../README.md) · [CSU44012 · Topics in Functional Programming](../../README.md) · [Year 4](../../../README.md)</sub>

# Exercise 03 · Sequencing and repetition in IO

**IO actions · Sequencing · Recursive control flow**

This exercise explores how Haskell represents effectful computations as values and how they are executed through monadic sequencing.

## Implementation

In [`app/Main.hs`](app/Main.hs):

- `f1` sequences a list of `IO` actions and returns the final action's result.
- `while` repeatedly executes an `IO Bool` action until it returns `False`.
- `f2` executes a list of IO actions while collecting each result.
- `read10` demonstrates constructing a sequence of ten `getChar` actions.

The program first prints a sequence of characters, then runs a terminal-driven loop and finally waits for ten characters of user input.

## Running the example

```bash
stack build
stack exec MonadExercises-exe
```

**Interactive program:** the loop prompts for `1` to continue and `0` to stop; afterwards, the program reads ten characters. The empty-list branch of `f1` is deliberately not a total operation, so it should not be interpreted as a general-purpose safe sequencing API.


[Browse source](app/Main.hs)

---

<sub>[← Back to Weekly exercises](../README.md) · [Topics in Functional Programming](../../README.md) · [Year 4](../../../README.md)</sub>
