<sub>[← CSU33061 · Artificial Intelligence I](../../README.md) · [Year 3](../../../README.md)</sub>

# Assignment 01 · A* search in Prolog

**CSU33061 · Artificial Intelligence I · Trinity College Dublin · Year 3 · February 2024**
**Prolog**

**A\* search** over propositional Prolog knowledge bases. A state is the list of propositions still to be proved. Resolving the first proposition against a clause in the knowledge base replaces it with the clause's body, giving a successor state with a cost.

The code is in **[`astar.pl`](astar.pl)**.

## Predicates

| Predicate | Purpose |
|---|---|
| `arc/4` | Generates successor states and their step costs from the knowledge base |
| `heuristic/2` | Estimates remaining work as the number of propositions left |
| `goal/1` | Recognises the empty goal list `[]` |
| `add2frontier/3` | Adds new successor states to the frontier |
| `score_frontier/2` | Keys each frontier entry by its `f`-score |
| `sort_frontier/2` | Orders the frontier by `f = g + h`, keeping ties in order |
| `astar/4` | Starts the search from the initial node |
| `search/4` | Expands the frontier and returns the path once a goal is reached |

## How the frontier is ordered

Frontier entries have the form `[Node, Path, Cost]`, where `Cost` is the cost so far, `g(n)`. `heuristic/2` gives `h(n)`, the length of the remaining goal list. Before each expansion, `sort_frontier/2` sorts the frontier by `f(n) = g(n) + h(n)` with Prolog's stable `keysort/2`, so the cheapest-looking node is expanded next.

## Example

The assignment's example query, run in SWI-Prolog:

```prolog
?- astar([q], Path, Cost, [[q,a], [q,b,c], [a], [b], [c]]).
Path = [[q], [a], []],
Cost = 2.5.
```

The search proves `q` through `a` (cost 1.5 + 1) rather than through `b` and `c`.

To load it:

```bash
swipl -s astar.pl
```

The assignment brief specified `arc/4`, `heuristic/2` and `goal/1`; the brief, lecture notes and sample solutions aren't included.

---

<sub>[← Back to Artificial Intelligence I](../../README.md) · [Year 3](../../../README.md)</sub>
