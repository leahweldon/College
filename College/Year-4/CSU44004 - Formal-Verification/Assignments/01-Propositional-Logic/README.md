# Assignment 1 — Propositional logic

**Natural deduction · Classical propositional reasoning · Conan proof editor**

Three original proof submissions explore the rules for conjunction, disjunction, negation and implication. The exercises progress from familiar propositional identities to a classical result requiring nested subproofs.

## Proof index

| Question | Sequent | Derivation | Editor file | Steps |
|---|---|---|---|---:|
| 1 · Distributivity | `A ∧ (B ∨ C) ⊢ (A ∧ B) ∨ (A ∧ C)` | [Read proof](proofs/a1-1.md) | [`a1-1.proof`](proofs/a1-1.proof) | 10 |
| 2 · De Morgan | `¬(A ∨ B) ⊢ ¬A ∧ ¬B` | [Read proof](proofs/a1-2.md) | [`a1-2.proof`](proofs/a1-2.proof) | 10 |
| 3 · Peirce's law | `⊢ ((A → B) → A) → A` | [Read proof](proofs/a1-3.md) | [`a1-3.proof`](proofs/a1-3.proof) | 11 |

## Reading the derivations

Each **readable proof** preserves the statements, natural-deduction rule labels, line references and assumption scopes extracted from its saved Conan file. The companion `.proof` file is the original submission format; it requires a compatible version of the Conan editor to open interactively.

All 31 stored steps across the three submissions are marked verified in the saved files, and each final line matches the recorded goal.

[← Module overview](../../README.md)
