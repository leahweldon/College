<sub>[← CSU34011 · Symbolic Programming](../../README.md) · [Year 3](../../../README.md)</sub>

# Assignment 01 · Recursive arithmetic in Prolog

**CSU34011 · Symbolic Programming · Trinity College Dublin · Year 3 · Semester 1, 2023**
**Prolog**

Arithmetic done with **symbolic terms and recursion** instead of Prolog's built-in arithmetic. Positive numbers are built with `s/1` (successor), negative numbers with `p/1` (predecessor), and `0` is the base case, so `s(s(0))` is 2 and `p(0)` is −1.

## Source

[`assignment-01.pl`](assignment-01.pl)

| Exercise | Predicates | Purpose |
|---|---|---|
| 1 | `add2/3` | Adds successor numerals and nested `+` terms |
| 2 | `add3/3` | Adds predecessor terms too, cancelling `s` against `p` |
| 3 | `minus/2` | Negation |
| 4 | `add4/3` | Addition with explicit negation |
| 5 | `subtract/3` | Subtraction via negation and addition |
| 6 | `add5/3`, `subtract2/3` | Subtraction expressions nested inside numerals |

## Example queries

```bash
swipl -s assignment-01.pl
```

```prolog
?- add2(0, s(0)+s(s(0)), Z).
Z = s(s(s(0))).

?- minus(s(s(0)), Z).
Z = p(p(0)).

?- add4(-p(s(0)), s(s(0)), Z).
Z = s(s(0)).
```

The file is as submitted, including cuts and commented-out earlier attempts.

---

<sub>[← Back to Symbolic Programming](../../README.md) · [Year 3](../../../README.md)</sub>
