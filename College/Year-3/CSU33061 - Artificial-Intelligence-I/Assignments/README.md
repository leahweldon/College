<sub>[← CSU33061 · Artificial Intelligence I](../README.md) · [Year 3](../../README.md)</sub>

# Assignments

**CSU33061 · Artificial Intelligence I · Trinity College Dublin · Year 3 · Semester 2, 2023–24**
**Prolog · Python**

Two assessed assignments: A* search written in Prolog, and tabular Q-learning in a Python grid world.

| Assignment | Focus | Files |
|---|---|---|
| [01 · A* search](Assignment-01-A-Star-Search/README.md) | Heuristic search over Prolog knowledge bases, with path and cost tracking | [`astar.pl`](Assignment-01-A-Star-Search/astar.pl) |
| [02 · Q-learning](Assignment-02-Q-Learning/README.md) | Q-values, exploration versus exploitation, discounted rewards | [`hw2.py`](Assignment-02-Q-Learning/hw2.py), [answers](Assignment-02-Q-Learning/Homework-02-Answers-Redacted.pdf), [training figure](Assignment-02-Q-Learning/results/steps-to-success.png) |

## Topics

- State spaces, search frontiers and graph search
- Heuristics, path costs and A* ordering
- Reasoning over propositional knowledge bases
- Markov decision processes and reinforcement learning
- Tabular Q-learning, temporal-difference updates and epsilon-greedy action selection
- Tracking training progress over episodes

## Running them

`astar.pl` loads in SWI-Prolog. `hw2.py` needs Python with `numpy`, `pandas`, `matplotlib` and a desktop for its Tkinter window. The [provenance notes](PROVENANCE.md) separate my work from the course-provided starter code.

---

<sub>[← Back to Artificial Intelligence I](../README.md) · [Year 3](../../README.md)</sub>
