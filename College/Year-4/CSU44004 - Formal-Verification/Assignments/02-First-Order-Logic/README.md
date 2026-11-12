# Assignment 2 — First-order logic

**Quantified statements · Natural deduction · Classical reasoning · Conan proof editor**

Five original proof submissions investigate existential witnesses, universally quantified premises, quantifier negation and the use of nested assumptions in first-order logic.

## Proof index

| Question | Sequent | Derivation | Editor file | Steps |
|---|---|---|---|---:|
| 1 · Existence | `∃x(P(x) ∧ Q(x)) ⊢ ∃yP(y) ∧ ∃zQ(z)` | [Read proof](proofs/a2-1.md) | [`a2-1.proof`](proofs/a2-1.proof) | 9 |
| 2 · Implication | `∃x(P(x) → Q(x)), ∀yP(y) ⊢ ∃zQ(z)` | [Read proof](proofs/a2-2.md) | [`a2-2.proof`](proofs/a2-2.proof) | 8 |
| 3 · Negated universal | `¬∀xP(x) ⊢ ∃x¬P(x)` | [Read proof](proofs/a2-3.md) | [`a2-3.proof`](proofs/a2-3.proof) | 10 |
| 4 · Quantified implication | `(∀xP(x)) → S ⊢ ∃x(P(x) → S)` | [Read proof](proofs/a2-4.md) | [`a2-4.proof`](proofs/a2-4.proof) | 21 |
| 5 · Nested quantifiers | `¬∀x∃yP(x,y) ⊢ ∃x∀y¬P(x,y)` | [Read proof](proofs/a2-5.md) | [`a2-5.proof`](proofs/a2-5.proof) | 18 |

## What the proofs illustrate

The first two exercises use witness selection and quantifier rules to connect quantified statements. The remaining three require additional classical reasoning, including indirect proof, negation and quantifier manipulation. The final two submissions contain the most deeply nested subproofs in this set.

The original `.proof` documents are **Conan-editor serialised objects**, not ordinary text. The adjacent Markdown files make every retained derivation readable on GitHub, including step numbers, rule references and nesting. They are faithful representations of the stored rows rather than new solutions.

All 66 stored proof rows are marked verified in their saved files and each final line matches its goal.

[← Module overview](../../README.md)
