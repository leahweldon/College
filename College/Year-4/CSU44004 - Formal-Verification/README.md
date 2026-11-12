# CSU44004 — Formal Verification

**Trinity College Dublin · Computer Science · Year 4 · 2024–2025**  
**Propositional logic · First-order logic · Natural deduction · Dafny**

This module explores how mathematical logic supports rigorous arguments about programs and their behaviour. The retained coursework centres on **natural-deduction proof construction**, moving from propositional connectives to quantified formulas, alongside a collaborative exercise implementing string algorithms in Dafny.

The archive contains **eight proof-editor submissions**, each accompanied by a readable, line-by-line derivation for GitHub, and a separate co-authored Dafny source file. It focuses on the actual work rather than redistributing the development environments or lecture materials.

## Coursework index

| Work | Core concepts | Explore |
|---|---|---|
| **Assignment 1 — Propositional logic** | Conjunction/disjunction rules, negation, distributivity and Peirce's law | [Three natural-deduction proofs](Assignments/01-Propositional-Logic/README.md) |
| **Assignment 2 — First-order logic** | Existential and universal quantification, witnesses, nested assumptions and classical proof techniques | [Five quantified-logic proofs](Assignments/02-First-Order-Logic/README.md) |
| **Collaborative Dafny exercise** | Prefix testing, substring search and longest common substring | [String-algorithm implementation](Collaborative-Dafny-Exercises/README.md) |

## Featured work - Formal proof construction

The original assignments were completed using **Conan**, an educational natural-deduction proof editor. Each `.proof` file preserves a proof tree with formulas, justifying rules, line references and nested assumption scopes. GitHub cannot natively display that serialised file format, so each saved proof also has a [readable Markdown derivation](Assignments/01-Propositional-Logic/proofs/a1-3.md) derived from the same original file.

| Proof | Goal | Steps | Maximum scope depth |
|---|---|---:|---:|
| [Propositional A1-1](Assignments/01-Propositional-Logic/proofs/a1-1.md) | Distributivity of ∧ over ∨ | 10 | 2 |
| [Propositional A1-2](Assignments/01-Propositional-Logic/proofs/a1-2.md) | De Morgan's law | 10 | 2 |
| [Propositional A1-3](Assignments/01-Propositional-Logic/proofs/a1-3.md) | Peirce's law | 11 | 4 |
| [First-order A2-1](Assignments/02-First-Order-Logic/proofs/a2-1.md) | Existential witness reasoning | 9 | 2 |
| [First-order A2-2](Assignments/02-First-Order-Logic/proofs/a2-2.md) | Quantified implication | 8 | 2 |
| [First-order A2-3](Assignments/02-First-Order-Logic/proofs/a2-3.md) | Negating a universal claim | 10 | 4 |
| [First-order A2-4](Assignments/02-First-Order-Logic/proofs/a2-4.md) | Existential form of an implication | 21 | 5 |
| [First-order A2-5](Assignments/02-First-Order-Logic/proofs/a2-5.md) | Negating nested quantifiers | 18 | 6 |

Across the eight retained proofs there are **97 saved proof steps**. Every step is marked verified in the original editor's saved state, and each proof's final line matches the recorded target formula.

## Dafny - From logical specifications to algorithms

The [collaborative Dafny exercise](Collaborative-Dafny-Exercises/README.md), attributed to **Leah Weldon and Martha Ryan**, explores the relationship between prefixes, substrings and longest common substrings. It implements four related methods using string slicing and iteration.

## Working with the files

**Reading proofs on GitHub:** Open the assignment pages above, then select a *Read proof* link to inspect the full natural-deduction derivation. The `.proof` files themselves are the original saved Conan documents and require a compatible editor for interactive use.

**Working with Dafny:** Open [`strings1.dfy`](Collaborative-Dafny-Exercises/strings1.dfy) in a compatible Dafny environment. See the [exercise notes](Collaborative-Dafny-Exercises/README.md).

## Repository structure

```text
CSU44004 - Formal-Verification/
├── README.md
├── PROVENANCE.md
├── Assignments/
│   ├── 01-Propositional-Logic/
│   │   ├── README.md
│   │   └── proofs/               # 3 original .proof files + readable .md traces
│   └── 02-First-Order-Logic/
│       ├── README.md
│       └── proofs/               # 5 original .proof files + readable .md traces
└── Collaborative-Dafny-Exercises/
    ├── README.md
    └── strings1.dfy
```

## Academic context and source attribution

The eight Conan proofs are preserved as student submission artifacts; the accompanying Markdown tables are navigational presentations of their stored content. The Dafny file is **collaboratively authored**, not an individual project.

Original course handouts, exam papers, and bundled copies of Conan/JavaFX are not included. See [provenance and verification notes](PROVENANCE.md) for what the archive can and cannot establish.
