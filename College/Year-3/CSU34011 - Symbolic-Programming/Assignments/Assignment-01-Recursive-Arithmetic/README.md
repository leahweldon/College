# Assignment 01 — Recursive Arithmetic in Prolog

**CSU34011 · Symbolic Programming · Semester 1, 2023**

## Overview

The first assessed exercise set explores numerical computation through **symbolic terms and recursion**, rather than built-in Prolog arithmetic. The coursework represents positive values using `s/1` (successor) and negative values using `p/1` (predecessor), with `0` as the base numeral.


## Source

[`assignment-01.pl`](assignment-01.pl)

| Exercise | Predicates | Purpose |
|---|---|---|
| 1 | `add2/3` | Addition of successor numerals and compound `+` terms |
| 2 | `add3/3` | Extends addition to predecessor terms and positive/negative cancellation |
| 3 | `minus/2` | Represents symbolic negation |
| 4 | `add4/3` | Handles explicit unary negation in addition |
| 5 | `subtract/3` | Attempts subtraction using symbolic negation and addition |
| 6 | `add5/3`, `subtract2/3` | Extends arithmetic to subtraction expressions embedded in numerals |

## Try the coursework

Open SWI-Prolog from this folder and load the original source:

```bash
swipl -s assignment-01.pl
```

Representative exercise queries from the assignment brief include:

```prolog
?- add2(0, s(0)+s(s(0)), Z).
?- minus(s(s(0)), Z).
?- add4(-p(s(0)), s(s(0)), Z).
?- subtract2(p(0), p(s(0))-s(s(0)), Z).
```

## Archival status

The student-authored clauses, cuts and commented-out attempts are intentionally retained without post-hoc corrections. Lecturer-provided solutions and marking materials are not bundled.
