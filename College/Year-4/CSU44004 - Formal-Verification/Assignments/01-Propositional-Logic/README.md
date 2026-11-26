<sub>[← CSU44004 · Formal Verification](../../README.md) · [Year 4](../../../README.md)</sub>

# Assignment 1 · Propositional logic

**CSU44004 · Formal Verification · Trinity College Dublin · Year 4 · 2024–25**  
**Natural deduction · Conan proof editor**

Three natural-deduction proofs using the rules for conjunction, disjunction, negation and implication. The exercises progress from familiar propositional identities to a classical result requiring nested subproofs.

## Proof index

| Question | Sequent | Derivation | Editor file | Steps |
|---|---|---|---|---:|
| 1 · Distributivity | `A ∧ (B ∨ C) ⊢ (A ∧ B) ∨ (A ∧ C)` | [Read proof](proofs/a1-1.md) | [`a1-1.proof`](proofs/a1-1.proof) | 10 |
| 2 · De Morgan | `¬(A ∨ B) ⊢ ¬A ∧ ¬B` | [Read proof](proofs/a1-2.md) | [`a1-2.proof`](proofs/a1-2.proof) | 10 |
| 3 · Peirce's law | `⊢ ((A → B) → A) → A` | [Read proof](proofs/a1-3.md) | [`a1-3.proof`](proofs/a1-3.proof) | 11 |

## Reading the derivations

Each **readable proof** lists the formulas, rule names, line references and assumption boxes from its Conan file, so it can be read on GitHub. The `.proof` file is the submitted version and opens in the Conan editor.

All 31 steps are marked verified, and each proof ends on its goal.

---

<sub>[← Back to Formal Verification](../../README.md) · [Year 4](../../../README.md)</sub>
