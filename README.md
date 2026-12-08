# Computer Science at Trinity College Dublin

**Leah Weldon · 2021–2026**  
**MCS Computer Science, Distinction · BA (Mod.) Computer Science, First Class Honours**

[![Check links](https://github.com/leahweldon/College/actions/workflows/check-links.yml/badge.svg)](https://github.com/leahweldon/College/actions/workflows/check-links.yml)

Five years of coursework, from my first Java programs and ARM assembly to an MCS dissertation on fairness and robustness in AI safety classifiers. Every module has its own write-up, and the larger projects live in their own repositories with full source code, tests and history.

**[Featured work](#featured-work)** · **[Year by year](#year-by-year)** · **[Beyond the coursework](#beyond-the-coursework)** · **[Technical breadth](#technical-breadth)** · **[How this repository is organised](#how-this-repository-is-organised)**

---

## Featured work

<table>
<tr>
<td width="50%" valign="top">
<a href="https://github.com/leahweldon/mscs-dissertation-fairness-robustness"><img src="assets/featured/dissertation.png" alt="MCS dissertation: Fairness and Robustness in Risk Detection Models"></a>
<b>Fairness and Robustness in Risk Detection Models</b><br>
MCS dissertation stress-testing four open-source toxicity classifiers across six datasets. Up to 72% of reworded hate evades detection, unevenly across target groups, and the same identity encoding inside the models drives both evasion and false positives.<br>
<a href="https://github.com/leahweldon/mscs-dissertation-fairness-robustness">Code</a> · <a href="College/Year-5/CS7092%20-%20Dissertation/Fairness-and-Robustness-in-Risk-Detection-Models.pdf">Dissertation</a> · <a href="College/Year-5/CS7092%20-%20Dissertation/README.md">Write-up</a>
</td>
<td width="50%" valign="top">
<a href="https://github.com/leahweldon/CodeCraft"><img src="assets/featured/codecraft.png" alt="CodeCraft: IBM-sponsored AI developer assistant"></a>
<b>CodeCraft</b><br>
An IBM-sponsored, multi-model AI developer assistant for code analysis, generation and translation, built by an eleven-person team. Won <b>first place and the Industry Award</b> at the 2024 Software Engineering Showcase.<br>
<a href="https://github.com/leahweldon/CodeCraft">Code</a> · <a href="College/Year-3/CSU33013%20-%20Software-Engineering-Project-II/README.md">Write-up</a>
</td>
</tr>
<tr>
<td width="50%" valign="top">
<a href="https://github.com/leahweldon/Query-Potter"><img src="assets/featured/query-potter.png" alt="Query Potter: Lucene search engine"></a>
<b>Query Potter</b><br>
A Lucene search engine over TREC news collections. Field-aware queries, pseudo-relevance feedback and rank fusion lifted MAP by 55% over a BM25 baseline.<br>
<a href="https://github.com/leahweldon/Query-Potter">Code</a> · <a href="College/Year-5/CS7IS3%20-%20Information-Retrieval-and-Web-Search/README.md">Write-up</a>
</td>
<td width="50%" valign="top">
<a href="https://github.com/leahweldon/Clarity-Layer"><img src="assets/featured/clarity-layer.png" alt="Clarity Layer: adaptive reading workspace"></a>
<b>Clarity Layer</b><br>
An adaptive reading workspace that adjusts how documents are presented, with a scrutable user model that logs and explains every adaptation.<br>
<a href="https://leahweldon.github.io/Clarity-Layer/">Live demo</a> · <a href="https://github.com/leahweldon/Clarity-Layer">Code</a> · <a href="College/Year-5/CS7IS5%20-%20Adaptive-Applications/README.md">Write-up</a>
</td>
</tr>
<tr>
<td width="50%" valign="top">
<a href="https://github.com/leahweldon/Adversarial-Search-vs-RL"><img src="assets/featured/search-vs-rl.png" alt="Adversarial search vs reinforcement learning"></a>
<b>Adversarial Search vs Reinforcement Learning</b><br>
Minimax, alpha-beta pruning, Q-learning and a PyTorch DQN built from scratch and compared in Tic Tac Toe and Connect 4.<br>
<a href="https://github.com/leahweldon/Adversarial-Search-vs-RL">Code</a> · <a href="College/Year-5/CS7IS2%20-%20Artificial-Intelligence/README.md">Write-up</a>
</td>
<td width="50%" valign="top">
<a href="https://github.com/leahweldon/emerald-isle"><img src="assets/featured/emerald-isle.png" alt="Emerald Isle: real-time renderer of Ireland"></a>
<b>Emerald Isle</b><br>
My Year 4 graphics project, rebuilt from scratch in 2026: a real-time renderer of Ireland and an endless sea of procedural islands in C++17 and OpenGL 3.3, with streamed terrain, cascaded shadows, reflective water and GPU rain. It also runs in the browser and on phones.<br>
<a href="https://leahweldon.github.io/emerald-isle/">Live demo</a> · <a href="https://github.com/leahweldon/emerald-isle">Code</a> · <a href="College/Year-4/CSU44052%20-%20Computer-Graphics/README.md">Original project</a>
</td>
</tr>
</table>

### More projects

| Project | What it is | Stack |
|---|---|---|
| [Urban Data Logger](https://github.com/leahweldon/urban-data-logger) | A phone sensor logger with live weather, a journey-analysis engine and a [live demo](https://leahweldon.github.io/urban-data-logger/) | Vue 3, TypeScript, Firebase |
| [Melody Transformer](https://github.com/leahweldon/melody-transformer) | Two GPTs that write melodies, evaluated on held-out tunes, with a [listening page](https://leahweldon.github.io/melody-transformer/) | Python, PyTorch |
| [Maze Search vs MDP](https://github.com/leahweldon/Maze-Search-vs-MDP) | DFS, BFS, A\*, Value and Policy Iteration benchmarked on mazes up to 100 × 100 | Python |
| [Haskell Image Server](https://github.com/leahweldon/Haskell-Image-Server) | A drawing eDSL with affine transforms, alpha compositing and a raster renderer, served as a web gallery | Haskell, Scotty |
| [Minesweeper-o-Matic](https://github.com/leahweldon/Minesweeper-o-Matic) | Browser Minesweeper with a move assistant that solves boards by deduction | Haskell, Threepenny GUI |
| [Parallel Multi-Kernel Convolution](https://github.com/leahweldon/Parallel-Multi-Kernel-Convolution) | A convolution kernel accelerated with SIMD and multithreading | C, SSE, OpenMP |
| [Morse Code Game](https://github.com/leahweldon/Microprocessor-Systems-Morse-Code-Game) | An embedded Morse-code learning game on the Raspberry Pi Pico | C, ARM assembly |
| [Zebra Puzzle Solver](https://github.com/leahweldon/Zebra-Puzzle-Solver) | A constraint-based logic puzzle solver | Java |
| [Melody Masters](https://github.com/leahweldon/Melody-Masters) | A playable 2026 rebuild of my Year 3 group project's music-guessing game | React |
| [The Trials of the Mind](https://github.com/leahweldon/The-Trials-of-the-Mind) | A branching interactive-fiction game | Twine, SugarCube |

---

## Year by year

| Year | Focus | Highlights |
|---|---|---|
| **[Year 5](College/Year-5/README.md)** · 2025–26 | Research and applied AI | MCS dissertation · Query Potter · Clarity Layer · game-playing agents · security and privacy of ML systems · urban sensing app |
| **[Year 4](College/Year-4/README.md)** · 2024–25 | Advanced topics | Transformer melody generation · OpenGL terrain · Haskell eDSL and web apps · formal proof · HCI case study |
| **[Year 3](College/Year-3/README.md)** · 2023–24 | Engineering at scale | CodeCraft (IBM, award-winning) · compilers with Flex and Bison · UDP protocol design · A\* and Q-learning · SIMD parallelism |
| **[Year 2](College/Year-2/README.md)** · 2022–23 | Systems and hardware | A processor designed in VHDL · C systems programming · embedded Raspberry Pi Pico game · industry client project |
| **[Year 1](College/Year-1/README.md)** · 2021–22 | Foundations | Java and object-oriented design · ARM assembly · digital logic in Verilog · Processing data visualisation · statistics in R |

---

## Beyond the coursework

**Teaching**

| Module | Role | When |
|---|---|---|
| CSU34011 · Symbolic Programming | Teaching assistant for third-year logic programming in Prolog | Semester 1, 2025–26 |
| MAU11002 · Mathematics, Statistics and Computation | Lab demonstrator for first-year statistics and computation | Semester 2, 2025–26 |

**Leadership and community**

| Role | Organisation | Years |
|---|---|---|
| Executive Committee Member | Central Societies Committee (CSC), Trinity's governing body for student societies | 2024–25 |
| Treasurer | DU Internet Society (Netsoc) | 2024–25 |
| Class Representative | Senior Sophister, Integrated Computer Science | 2024–25 |
| Public Relations Officer | DU Computer Science Society (DUCSS) | 2024 |
| General Officer | DU Computer Science Society (DUCSS) | 2022–24 |

---

## Technical breadth

| Area | Languages and tools | Where |
|---|---|---|
| **AI and machine learning** | Python, PyTorch, scikit-learn, Hugging Face, SHAP | Dissertation, Years 4–5 AI and ML, Year 3 AI |
| **Information retrieval** | Java, Apache Lucene, TREC evaluation | Year 5 |
| **Software engineering** | Java, Spring Boot, React, TypeScript, Flask, Docker, Git, CI | Years 2–5 |
| **Functional and logic programming** | Haskell, Prolog | Years 3–4 |
| **Systems and parallelism** | C, C++, POSIX threads, SIMD, OpenMP | Years 2–3 |
| **Hardware and low-level** | VHDL, Verilog, ARM and x86 assembly, Raspberry Pi Pico | Years 1–3 |
| **Graphics** | C++, OpenGL, GLSL, WebGL 2 | Year 4 and the Emerald Isle rebuild |
| **Networking** | Python sockets, UDP, Docker Compose | Year 3 |
| **Data and statistics** | SQL, R, Excel | Years 1–3 |
| **Human-centred computing** | User research, prototyping, scrutable adaptation, responsible AI | Years 3–5 |

---

## How this repository is organised

```text
College/
├── Year-1/ … Year-5/
│   ├── README.md                  # Overview of the year
│   └── <CODE> - <Module-Name>/
│       ├── README.md              # What the module covered and what I built
│       ├── PROVENANCE.md          # Authorship and what's included (where relevant)
│       └── …                      # Code, reports and supporting material
```

- **Every module has a README** summarising the work, with links to code and reports.
- **Larger projects have their own repositories**, linked from their modules, with full commit history.
- **Group work credits every contributor.** Where it matters, the module explains which parts I built.
- **Course materials aren't included.** Lecture slides, assignment briefs and datasets belong to their authors.

This repository is a record of my own learning. Please don't submit any of it as your own coursework.
