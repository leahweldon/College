<sub>[← Weekly exercises](../README.md) · [CSU44012 · Topics in Functional Programming](../../README.md) · [Year 4](../../../README.md)</sub>

# Exercise 09 · Calculator with a Threepenny GUI

**Browser user interfaces · Event callbacks · Expression evaluation**

A small browser-based calculator built using **Threepenny GUI**. The exercise pairs a Haskell event loop with a simple expression tokenizer and evaluator.

## Implementation

[`app/Main.hs`](app/Main.hs) creates a read-only display, a four-row button grid, and click handlers for digits, arithmetic operators, clear and evaluate. Each button event updates the display through Threepenny's UI monad.

The calculator handles addition, subtraction, multiplication and division. The evaluator processes binary operations **from left to right**, rather than implementing conventional arithmetic precedence or parentheses; division by zero and invalid input produce `Error`.

## Running the example

```bash
stack build
stack exec Week11Assignment-exe
```

Threepenny starts a local GUI server. Open the URL reported in the terminal (typically `http://localhost:8023`) in a browser while the process is running.

This is a focused exercise in GUI event handling and state updates, not a full mathematical expression parser.


[Browse source](app/Main.hs)

---

<sub>[← Back to Weekly exercises](../README.md) · [Topics in Functional Programming](../../README.md) · [Year 4](../../../README.md)</sub>
