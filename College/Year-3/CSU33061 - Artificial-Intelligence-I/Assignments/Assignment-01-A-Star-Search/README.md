# Assignment 01 - A* Search in Prolog

**CSU33061 · Artificial Intelligence I · February 2024**

## Overview

The assignment investigates **A* graph search** over propositional Prolog knowledge bases. A state is a list of propositions that remain to be proved. Applying a clause can replace the first proposition with its body, producing a successor state with a defined cost.

The coursework implementation is in **[`astar.pl`](astar.pl)**.

## Source walkthrough

| Predicate | Purpose |
|---|---|
| `arc/4` | Derive successor states and transition costs from a knowledge base |
| `heuristic/2` | Estimate remaining work from the length of the current state |
| `goal/1` | Recognise the empty goal list `[]` |
| `add2frontier/3` | Merge generated successor states into the search frontier |
| `score_frontier/2` | Convert frontier entries into `f`-score–keyed entries |
| `sort_frontier/2` | Order frontier entries by `f = g + h`, preserving equal-priority entries |
| `astar/4` | Initialise the search with a starting node, path and accumulated cost |
| `search/4` | Expand the frontier and reconstruct a path when a goal is reached |

### Example invocation

The course assignment supplied the following form of query for investigation:

```prolog
?- astar([q], Path, Cost, [[q,a], [q,b,c], [a], [b], [c]]).
```

In a local **SWI-Prolog** environment, load the source:

```bash
swipl -s astar.pl
```

## Frontier ordering

Frontier entries take the form `[Node, Path, Cost]`, where `Cost` is the accumulated cost `g(n)`. The `heuristic/2` predicate supplies `h(n)` as the length of the remaining goal list. Before expanding the next node, `sort_frontier/2` orders the frontier by the computed priority `f(n) = g(n) + h(n)` using Prolog's stable `keysort/2`.

This prioritisation implements the intended A* selection rule.

## Archive notes

The original assessment brief, lecture PDFs and sample solutions are not redistributed. This repository version follows the retained coursework implementation, with frontier ordering based on `g + h`.
