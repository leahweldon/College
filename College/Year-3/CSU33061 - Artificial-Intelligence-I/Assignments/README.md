# CSU33061 - Artificial Intelligence I: Coursework

**Trinity College Dublin · Year 3 · Semester 2, 2023–2024**  
**Languages:** Prolog and Python

## Overview

This directory contains two pieces of assessed coursework for **CSU33061 - Artificial Intelligence I**: a Prolog implementation of a heuristic search exercise, and a Q-learning grid-world exercise supplied as an instructor-adapted Python framework with student responses and a training output figure.

The archive prioritises **original coursework evidence and clear provenance** over uploading lecture notes, model solutions, duplicated briefs or unrelated teaching material.

| Assignment | Technical focus | Contents |
|---|---|---|
| [01 — A* Search](Assignment-01-A-Star-Search/README.md) | Heuristic graph search over propositional Prolog knowledge bases; path and cost tracking | [`astar.pl`](Assignment-01-A-Star-Search/astar.pl) |
| [02 — Q-Learning](Assignment-02-Q-Learning/README.md) | Agent/environment interaction, Q-values, exploration vs exploitation, discounted rewards | [`hw2.py`](Assignment-02-Q-Learning/hw2.py), [answers PDF](Assignment-02-Q-Learning/Homework-02-Answers-Redacted.pdf), [training figure](Assignment-02-Q-Learning/results/steps-to-success.png) |

## Learning themes

- Graph search, state-space representations and search frontiers
- Heuristic functions, path costs and A* evaluation
- Declarative reasoning over propositional knowledge bases
- Markov decision processes and reinforcement-learning fundamentals
- Tabular Q-learning, temporal-difference updates and epsilon-greedy action selection
- Tracking training behaviour over episodes

## How to explore

Each assignment has its own README, original code and any retained evidence. `astar.pl` can be opened in a Prolog environment. `hw2.py` depends on a graphical Tkinter environment and historical versions of Python scientific libraries; the file is preserved for inspection rather than supplied as a verified modern executable.

**Provenance:** Read [PROVENANCE.md](PROVENANCE.md) for the distinction between individual work, instructor-provided material and the third-party Q-learning example on which the starter code was based.
