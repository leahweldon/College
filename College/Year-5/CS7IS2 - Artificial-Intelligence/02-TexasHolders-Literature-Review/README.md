<sub>[← CS7IS2 · Artificial Intelligence](../README.md) · [Year 5](../../README.md)</sub>

# Assignment 02 · TexasHolders: AI Approaches to No-Limit Texas Hold'em

**Six-person group literature review · CS7IS2 · March 2026**

**[Read the paper (PDF)](TexasHolders-Critical-Literature-Review.pdf)** · **[View the presentation (PDF)](TexasHolders-Presentation.pdf)** · **[Contributions](CONTRIBUTIONS.md)**

No-Limit Texas Hold'em has a game tree of roughly 10¹⁶¹ decision points, hidden information and a near-continuous action space, which makes it one of AI's hardest benchmark games. This critical review surveys **18 papers** spanning two decades of poker AI, from early abstraction-based solvers through CFR, DeepStack and Libratus to neural and LLM-based approaches.

## The argument

Poker AI has advanced through **trade-offs, not linear progress**. Moving from tabular game-theoretic solvers to learned representations cut memory and deployment costs, but gave up the formal exploitability guarantees that made earlier systems compelling. Hybrid systems, which combine an offline "blueprint" strategy with real-time subgame solving, have become the dominant design. Multiplayer poker remains the biggest open problem: current methods either stretch two-player theory beyond its guarantees or abandon game-theoretic reasoning altogether.

The review compares the literature along six dimensions:

1. Theoretical guarantees vs empirical performance
2. State and action abstraction
3. Scalability and compute requirements
4. Offline computation vs real-time solving
5. Neural networks and deep learning
6. Heads-up vs multiplayer settings

## My contribution

I wrote the cross-paper analysis of **scalability and compute**, which showed that poker AI systems *relocate* computational effort rather than eliminate it, through abstraction, smarter regret minimisation, real-time solving or learned models. I also wrote the **Methodology** section and prepared slide 5 of the presentation.

My assigned papers were *Solving Large Imperfect Information Games Using CFR+*, *Safe and Nested Subgame Solving for Imperfect-Information Games* and *Student of Games*.

## Team

Ellen Clarke · Jamie Flanagan · Faith Olopade · Jaedon Paget · Martha Ryan · Leah Weldon

See [CONTRIBUTIONS.md](CONTRIBUTIONS.md) for each member's sections and papers.

---

<sub>[← Back to Artificial Intelligence](../README.md) · [Year 5](../../README.md)</sub>
