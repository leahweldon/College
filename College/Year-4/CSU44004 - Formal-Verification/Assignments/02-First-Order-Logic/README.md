<sub>[← CSU44004 · Formal Verification](../../README.md) · [Year 4](../../../README.md)</sub>

# Assignment 2 · First-order logic

**CSU44004 · Formal Verification · Trinity College Dublin · Year 4 · 2024–25**  
**Natural deduction · Quantifiers · Conan proof editor**

Five natural-deduction proofs covering existential witnesses, universally quantified premises, quantifier negation and the use of nested assumptions in first-order logic.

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

The `.proof` files are saved Conan-editor objects rather than text, so each has a Markdown version alongside it showing every line, rule reference and assumption box.

All 66 steps are marked verified, and each proof ends on its goal.

---

<sub>[← Back to Formal Verification](../../README.md) · [Year 4](../../../README.md)</sub>
