<sub>[← Year 5](../README.md) · [All years](../../../README.md)</sub>

# CS7IS2 · Artificial Intelligence

**Trinity College Dublin · Year 5 · 2025–26**  

**Python · Graph Search · A\* · Markov Decision Processes · Minimax & Alpha-Beta · Q-Learning · Deep Q-Networks · PyTorch**

When should an agent plan, when should it search, and when should it learn?

This module tackled that question from three directions: an empirical comparison of search and MDP planning on mazes, a group literature review of AI for poker, and a head-to-head study of game-tree search against reinforcement learning. Both programming projects have their own repositories, with full source code, tests and CI.

---

## Featured projects

### Maze Search vs MDP

[![The same maze solved by BFS, A*, Value Iteration and Policy Iteration](assets/maze-solutions.png)](https://github.com/leahweldon/Maze-Search-vs-MDP)

DFS, BFS, A\* (two heuristics), Value Iteration and Policy Iteration, implemented from scratch and benchmarked on mazes up to 100 × 100. Manhattan A\* expanded **47% fewer nodes** than BFS while still guaranteeing the shortest path, and a 10% chance of slipping made Policy Iteration about **6× slower**.

**[Repository](https://github.com/leahweldon/Maze-Search-vs-MDP)** · **[Assignment overview](01-Maze-Search-and-MDP/README.md)** · **[Report](01-Maze-Search-and-MDP/Maze-Search-vs-MDP-Report.pdf)**

### Adversarial Search vs Reinforcement Learning

[![Connect 4 head-to-head results](assets/connect4-head-to-head.png)](https://github.com/leahweldon/Adversarial-Search-vs-RL)

Minimax, alpha-beta pruning, tabular Q-learning and a PyTorch DQN, compared in Tic Tac Toe and Connect 4. Alpha-beta visited **96% fewer nodes** than Minimax; full-depth Connect 4 search couldn't pick one move in 30 minutes; and RL agents that beat a random player **lost every game** against depth-3 search.

**[Repository](https://github.com/leahweldon/Adversarial-Search-vs-RL)** · **[Assignment overview](03-Adversarial-Search-and-Reinforcement-Learning/README.md)** · **[Report](03-Adversarial-Search-and-Reinforcement-Learning/Adversarial-Search-vs-RL-Report.pdf)**

---

## Coursework

| Assignment | Focus | Deliverables |
|---|---|---|
| **[01 - Maze Search and MDP](01-Maze-Search-and-MDP/README.md)** | Individual: graph search, heuristics, dynamic programming, stochastic transitions | [38-page report](01-Maze-Search-and-MDP/Maze-Search-vs-MDP-Report.pdf) · [Source code](https://github.com/leahweldon/Maze-Search-vs-MDP) |
| **[02 - TexasHolders Literature Review](02-TexasHolders-Literature-Review/README.md)** | Six-person critical review of 18 papers on AI for No-Limit Texas Hold'em | [11-page paper](02-TexasHolders-Literature-Review/TexasHolders-Critical-Literature-Review.pdf) · [Presentation](02-TexasHolders-Literature-Review/TexasHolders-Presentation.pdf) |
| **[03 - Adversarial Search and RL](03-Adversarial-Search-and-Reinforcement-Learning/README.md)** | Individual: Minimax, alpha-beta, Q-learning and DQN in two-player games | [54-page report](03-Adversarial-Search-and-Reinforcement-Learning/Adversarial-Search-vs-RL-Report.pdf) · [Source code](https://github.com/leahweldon/Adversarial-Search-vs-RL) |

### Assignment 02 · TexasHolders

A group literature review tracing two decades of poker AI, from abstraction-based solvers through CFR, DeepStack and Libratus to neural and learning-based systems. The review's central argument is that the field advanced through **trade-offs, not linear progress**: learned representations cut memory and deployment cost, but gave up the formal exploitability guarantees of earlier game-theoretic solvers. I wrote the review's analysis of **scalability and compute**, which showed how systems relocate computational effort rather than eliminate it, along with the Methodology section.

---

## Methods and skills

| Area | Topics covered |
|---|---|
| **Search** | DFS, BFS, A\* and heuristic design, Minimax, alpha-beta pruning, depth-limited search with evaluation functions |
| **Planning under uncertainty** | MDPs, Bellman equations, Value Iteration, Policy Iteration, discount-factor and stochastic-transition sensitivity |
| **Reinforcement learning** | Tabular Q-learning, Deep Q-Networks, experience replay, target networks, ε-greedy exploration |
| **Game theory** | Imperfect-information games, CFR and CFR+, subgame solving, abstraction |
| **Engineering** | Python, PyTorch, reproducible seeded experiments, unit testing, CLI tooling, CI |
| **Research** | Experimental design, technical reports with code appendices, critical literature review |

## Folder structure

```text
CS7IS2 - Artificial-Intelligence/
├── README.md
├── PROVENANCE.md
├── assets/
├── 01-Maze-Search-and-MDP/
│   ├── README.md
│   └── Maze-Search-vs-MDP-Report.pdf
├── 02-TexasHolders-Literature-Review/
│   ├── README.md
│   ├── CONTRIBUTIONS.md
│   ├── TexasHolders-Critical-Literature-Review.pdf
│   └── TexasHolders-Presentation.pdf
└── 03-Adversarial-Search-and-Reinforcement-Learning/
    ├── README.md
    └── Adversarial-Search-vs-RL-Report.pdf
```

---

## Academic context

**Module:** CS7IS2 · Artificial Intelligence  
**Institution:** Trinity College Dublin  
**Programme:** Integrated Master's in Computer Science  
**Academic Year:** 2025–2026  
**Level:** Year 5

Assignments 1 and 3 are individual work. Assignment 2 is a six-person group project, with all contributors credited. Lecture material, assignment briefs and marking guidance are not included.

For further details, see [Provenance and attribution](PROVENANCE.md).

---

<sub>[← Back to Year 5](../README.md) · [All years](../../../README.md)</sub>
