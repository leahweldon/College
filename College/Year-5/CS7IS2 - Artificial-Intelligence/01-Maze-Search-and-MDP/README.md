<sub>[← CS7IS2 · Artificial Intelligence](../README.md) · [Year 5](../../README.md)</sub>

# Assignment 01 · Maze Search and MDP

**Individual coursework · CS7IS2 · February 2026**

**[Source code on GitHub](https://github.com/leahweldon/Maze-Search-vs-MDP)** · **[Read the report (PDF)](Maze-Search-vs-MDP-Report.pdf)**

![The same maze solved by BFS, A*, Value Iteration and Policy Iteration](../assets/maze-solutions.png)

When is it worth modelling navigation as a Markov Decision Process instead of just searching for a path? I implemented DFS, BFS, A\* with Manhattan and Euclidean heuristics, Value Iteration and Policy Iteration from scratch, then benchmarked them on seeded perfect and random mazes from 5 × 5 up to 100 × 100.

## Highlights

- **Heuristics matter:** on 50 × 50 random mazes, Manhattan A\* expanded 986 nodes against BFS's 1,874 (47% fewer), still guaranteeing the shortest path. Euclidean A\* expanded 1,588, because it fits a 4-connected grid less well.
- **Search vs planning:** search finds one path, whereas an MDP computes the best action from every cell. That's wasted work when moves are deterministic, and essential when they aren't.
- **Uncertainty is costly:** a 10% chance of slipping sideways made Policy Iteration about 6× slower on 20 × 20 mazes.
- **Value Iteration vs Policy Iteration:** Value Iteration ran 2.5× faster at 50 × 50 (425 ms vs 1,076 ms, γ = 0.95).

## What I built

- Seeded maze generators for perfect and random mazes
- Six solvers sharing a common interface, with runtime, node, frontier, path-length, iteration and memory metrics
- A stochastic "slip" transition model for the MDP solvers
- A YAML-driven experiment framework with multi-seed sweeps, aggregation and plotting
- A CLI for generating, solving, animating and exporting mazes

The 38-page report covers the design, results for every configuration, discussion and code appendices.

---

<sub>[← Back to Artificial Intelligence](../README.md) · [Year 5](../../README.md)</sub>
