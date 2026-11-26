<sub>[← Weekly exercises](../README.md) · [CSU44012 · Topics in Functional Programming](../../README.md) · [Year 4](../../../README.md)</sub>

# Exercise 04 · Recursive binary tree operations

**Recursive algebraic data types · Structural recursion**

A compact exercise in representing and traversing a binary tree using pattern matching.

## Implementation

[`app/Main.hs`](app/Main.hs) declares `Tree a` with `Leaf a` and `Node (Tree a) (Tree a)` constructors, then defines three recursive operations:

| Function | Behaviour |
|---|---|
| `count` | Counts both internal nodes and leaves |
| `depth` | Returns the depth, treating a single leaf as depth one |
| `flatten` | Collects the leaf values from left to right |

The demonstration tree is `Node (Leaf 1) (Node (Leaf 2) (Leaf 3))`. Its evaluation illustrates how each function follows the data structure's recursive shape.

## Running the example

```bash
stack build
stack exec TreeProject-exe
```

The tree functions are intentionally small and pure, making their base cases and recursive steps visible in the source.


[Browse source](app/Main.hs)

---

<sub>[← Back to Weekly exercises](../README.md) · [Topics in Functional Programming](../../README.md) · [Year 4](../../../README.md)</sub>
