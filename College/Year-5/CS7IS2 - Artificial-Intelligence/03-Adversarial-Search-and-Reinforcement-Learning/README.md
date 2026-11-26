<sub>[← CS7IS2 · Artificial Intelligence](../README.md) · [Year 5](../../README.md)</sub>

# Assignment 03 · Adversarial Search and Reinforcement Learning

**Individual coursework · CS7IS2 · April 2026**

**[Source code on GitHub](https://github.com/leahweldon/Adversarial-Search-vs-RL)** · **[Read the report (PDF)](Adversarial-Search-vs-RL-Report.pdf)**

![Connect 4 head-to-head results](../assets/connect4-head-to-head.png)

When should a game-playing agent search, and when can a learned policy compete? I built Tic Tac Toe and Connect 4 environments, then implemented and compared Minimax, alpha-beta pruning, tabular Q-learning and a PyTorch Deep Q-Network, evaluating each against fixed opponents and in 100-game head-to-head matches.

## Highlights

- **Pruning:** alpha-beta played identically to Minimax in Tic Tac Toe while visiting 96% fewer nodes (1.35M vs 30.7M) and running about 20× faster.
- **Intractability:** after 30 minutes and over 26 million nodes, full-depth Connect 4 search still hadn't chosen a single opening move, so depth-limited search with a hand-crafted evaluation function was essential.
- **Deeper isn't always better:** depth-4 alpha-beta won *less* often than depth 3 (95% vs 100%) at 4× the cost, because heuristic error accumulates at the search frontier.
- **The training–evaluation gap:** Q-learning and DQN beat a random Connect 4 player 87% and 78% of the time, yet lost every game against depth-3 search.
- **Function approximation helps:** in Tic Tac Toe, DQN drew 50% of games against optimal search, while tabular Q-learning drew only 13–16%.

## What I built

- Game environments with legal-move generation and terminal detection
- A single Minimax implementation with switchable alpha-beta pruning and full search instrumentation
- Tabular Q-learning and a DQN with experience replay and a target network, trained over 50,000 episodes
- Rule-based and random opponents, alternating-seat matchups and seeded experiment scripts
- A 36-test unit-test suite

The 54-page report covers the algorithms, experimental design, all results, discussion and code appendices.

---

<sub>[← Back to Artificial Intelligence](../README.md) · [Year 5](../../README.md)</sub>
