
# CSU33061 – Artificial Intelligence I

Coursework completed for **CSU33061 – Artificial Intelligence I**, Year 3 Computer Science, at **Trinity College Dublin** during the 2023–2024 academic year.

## Overview

Artificial Intelligence I explores foundational approaches to intelligent problem-solving, including state-space search, heuristic reasoning, knowledge representation and reinforcement learning.

The practical coursework applies these concepts through two programming assignments:

1. **A* Search in Prolog:** Implementing heuristic search over a propositional knowledge base, with explicit path-cost tracking and priority-based frontier exploration.
2. **Q-Learning in Python:** Investigating how an agent learns to navigate a grid-world environment through interaction, rewards and repeated training episodes.

Together, the assignments illustrate two different approaches to artificial intelligence: **model-based search**, where an algorithm explores a defined problem space, and **model-free reinforcement learning**, where an agent improves its behaviour through experience.

## Topics Covered

- Artificial intelligence fundamentals
- Intelligent agents and environments
- Problem formulation and state-space representation
- Uninformed and informed search
- Heuristic evaluation functions
- A* search and priority-based exploration
- Path-cost accumulation and solution reconstruction
- Knowledge representation and logical inference
- Prolog predicates, recursion and backtracking
- Markov decision processes
- Reinforcement learning fundamentals
- Tabular Q-learning
- Temporal-difference learning
- Reward functions and discounted future returns
- Exploration versus exploitation
- Epsilon-greedy action selection
- Learning-rate and exploration-rate decay
- Training episodes and performance visualisation

## Technology

| Category | Technologies |
|---|---|
| Programming Languages | Prolog, Python |
| Logic Programming | SWI-Prolog |
| Reinforcement Learning | Tabular Q-learning |
| Numerical Computing | NumPy |
| Data Processing | pandas |
| Visualisation | Matplotlib |
| Graphical Interface | Tkinter |
| Development Concepts | Heuristic Search, Knowledge Representation, Agent-Based Learning |

Technologies and dependencies vary between assignments.

## Repository Contents

The module contains two coursework assignments, with source files, individual documentation and retained submission evidence.

| Assignment | Description | Documentation |
|---|---|---|
| **Assignment 01 — A* Search** | Heuristic search over a Prolog knowledge base, including state transitions, path costs and frontier prioritisation | [View Assignment 01](Assignments/Assignment-01-A-Star-Search/README.md) |
| **Assignment 02 — Q-Learning** | Reinforcement learning in a grid-world environment, exploring agent behaviour, action selection and training performance | [View Assignment 02](Assignments/Assignment-02-Q-Learning/README.md) |

**[Browse all assignments](Assignments/README.md)**

## Assignment 01 - A* Search in Prolog

The first assignment implements a heuristic search algorithm for reasoning over a propositional knowledge base.

### Problem Representation

A search state is represented as a list of propositions that remain to be established.

The knowledge base contains clauses describing relationships between propositions. Expanding a state involves selecting an applicable clause and replacing the current proposition with the clause body.

This generates successor states that can be evaluated and explored.

### A* Search

A* combines the accumulated cost of reaching a state with an estimate of the remaining cost:

\[
f(n) = g(n) + h(n)
\]

Where:

- **g(n)** represents the accumulated path cost.
- **h(n)** represents the heuristic estimate of remaining work.
- **f(n)** determines the priority of a state in the search frontier.

The implementation uses the number of remaining propositions as its heuristic estimate.

Frontier entries contain the current state, traversal path and accumulated cost. The frontier is ordered by its calculated evaluation score before the next state is expanded.

### Implementation

| Predicate | Purpose |
|---|---|
| `arc/4` | Generate successor states from knowledge-base clauses |
| `heuristic/2` | Estimate the remaining cost of a state |
| `goal/1` | Identify a completed proof state |
| `add2frontier/3` | Combine newly generated states with the frontier |
| `score_frontier/2` | Associate frontier entries with evaluation scores |
| `sort_frontier/2` | Prioritise frontier entries using A* evaluation |
| `astar/4` | Initialise the search |
| `search/4` | Recursively explore states and construct a solution path |

The assignment demonstrates how search algorithms can be expressed through declarative rules while maintaining explicit control over traversal order and accumulated costs.

**Source:** [`astar.pl`](Assignments/Assignment-01-A-Star-Search/astar.pl)

**Documentation:** [Assignment 01 — A* Search](Assignments/Assignment-01-A-Star-Search/README.md)

## Assignment 02 - Q-Learning in a Grid World

The second assignment explores reinforcement learning through a grid-world navigation problem.

An agent learns to select actions by interacting with an environment and updating estimates of future rewards.

### Environment

The coursework uses a **5 × 5 grid world** containing:

- An agent with four possible movement actions.
- A goal state providing a positive reward.
- Two hazardous states providing negative rewards.
- Other traversable states with zero immediate reward.

The agent must learn an effective policy through repeated interaction with the environment.

### Q-Learning

Q-learning estimates the value of taking a particular action in a particular state.

Its update rule is:

\[
Q(s,a) \leftarrow Q(s,a) + \alpha \left[r + \gamma \max_{a'} Q(s',a') - Q(s,a)\right]
\]

Where:

- **Q(s,a)** is the estimated value of action `a` in state `s`.
- **α** is the learning rate.
- **r** is the reward received.
- **γ** is the discount factor.
- **s'** is the next state.

For terminal transitions, the implementation uses the immediate reward as the learning target.

### Exploration and Exploitation

The agent follows an epsilon-greedy action-selection strategy.

During training, it balances two behaviours:

- **Exploration:** Selecting a random action to gather information about the environment.
- **Exploitation:** Selecting an action with the highest currently estimated Q-value.

When several actions share the maximum Q-value, the implementation randomly selects among them.

The coursework also explores learning-rate and exploration-rate decay across training episodes.

### Training and Results

The retained Python program specifies **50 training episodes** and records the number of steps taken before each episode terminates.

The coursework submission includes a figure showing the number of steps associated with successful episodes.

![Steps needed for win across Q-learning training episodes](Assignments/Assignment-02-Q-Learning/results/steps-to-success.png)

*Training figure retained from the original coursework submission.*

### Files

| File | Description |
|---|---|
| [`hw2.py`](Assignments/Assignment-02-Q-Learning/hw2.py) | Python grid-world environment and tabular Q-learning implementation |
| [Homework 02 Answers](Assignments/Assignment-02-Q-Learning/Homework-02-Answers-Redacted.pdf) | Redacted copy of the coursework response sheet |
| [Training Figure](Assignments/Assignment-02-Q-Learning/results/steps-to-success.png) | Visual evidence of the submitted training results |

The Python environment originated from an existing open-source reinforcement-learning example and was adapted for university teaching. Its original copyright notice and attribution are preserved in the source.

**Documentation:** [Assignment 02 — Q-Learning](Assignments/Assignment-02-Q-Learning/README.md)

## Running the Coursework

### Assignment 01 - Prolog

Install SWI-Prolog, navigate to the first assignment directory and load the source:

```bash
swipl -s astar.pl
```

An example query using a propositional knowledge base is:

```prolog
?- astar([q], Path, Cost, [[q,a], [q,b,c], [a], [b], [c]]).
```

The implementation searches for a sequence of knowledge-base expansions that produces an empty list of unresolved propositions.

### Assignment 02 - Python

The retained Python file imports:

- NumPy
- pandas
- Matplotlib
- Tkinter

The program requires a graphical desktop environment to display the grid world.

The historical source can be inspected and syntax-checked using:

```bash
python -m py_compile hw2.py
```

The source is preserved primarily as coursework evidence rather than a maintained application.

## Coursework Provenance

This archive distinguishes original student work from instructor-provided frameworks and third-party code.

The A* assignment contains a Prolog implementation of the assessed search problem.

The Q-learning assignment uses a teaching framework adapted by **Beiran Chen** from **Morvan Zhou's** open-source reinforcement-learning maze project. The original attribution and licence notice are retained in `hw2.py`.

The accompanying answer sheet and training figure are preserved as evidence of the completed coursework.

For further details, see the [coursework provenance documentation](Assignments/PROVENANCE.md).

## Academic Context

**University:** Trinity College Dublin  
**Degree:** Computer Science  
**Module:** CSU33061 – Artificial Intelligence I  
**Academic Year:** 2023–2024  
**Year:** 3  
**Semester:** 2

## Archive Note

This repository forms part of a personal academic archive of Computer Science coursework completed at Trinity College Dublin.

Original coursework files and supporting evidence are accompanied by retrospective documentation. The Q-learning answer sheet has been redacted for public sharing.

Lecture slides, examination solutions and unrelated course materials are intentionally excluded.

The archive documents historical coursework and should not be interpreted as a collection of production-ready or comprehensively validated AI implementations.
