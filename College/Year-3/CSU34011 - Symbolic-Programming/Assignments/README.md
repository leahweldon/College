<sub>[← CSU34011 · Symbolic Programming](../README.md) · [Year 3](../../README.md)</sub>

# Assignments

**CSU34011 · Symbolic Programming · Trinity College Dublin · Year 3 · 2023–24**
**Prolog**

Two Prolog assignments covering recursion over symbolic terms, definite clause grammars, logic puzzles and finite-state automata. Both solve problems by stating logical relationships and recursive rules, rather than writing step-by-step algorithms.

| Assignment | Focus | Source |
|---|---|---|
| [01 · Recursive arithmetic](Assignment-01-Recursive-Arithmetic/README.md) | Successor numerals, recursive addition, negation and subtraction | [`assignment-01.pl`](Assignment-01-Recursive-Arithmetic/assignment-01.pl) |
| [02 · DCGs and automata](Assignment-02-DCGs-and-Automata/README.md) | Grammars, a logic puzzle, Fibonacci sequences and a finite-state machine | [`assignment-02.pl`](Assignment-02-DCGs-and-Automata/assignment-02.pl) |

## Assignment 01 · Recursive arithmetic

Arithmetic over numbers built from terms: `s/1` (successor) for positive numbers, `p/1` (predecessor) for negative ones, and `0` as the base case. The exercises build up from addition to cancelling positive and negative terms, negation, subtraction, and expressions mixing both.

**Key predicates:** `add2/3`, `add3/3`, `minus/2`, `add4/3`, `subtract/3`, `add5/3`, `subtract2/3`.

## Assignment 02 · DCGs and automata

Four problems:

1. **String recognition:** a definite clause grammar for strings with a central `0` between a sequence and its reverse.
2. **Logic puzzle:** three houses with different colours, nationalities and pets.
3. **Fibonacci:** generating lists of consecutive Fibonacci numbers.
4. **Finite-state automaton:** recognising a binary language with transitions and accepting states.

**Key predicates:** `s//0`, `nbd//0`, `all_unique/1`, `fib//0`, `tran/3`, `final/1`, `accept/1`, `l3/2`.

## Running them

Load either file in SWI-Prolog and type queries at the prompt:

```bash
swipl -s Assignment-01-Recursive-Arithmetic/assignment-01.pl
swipl -s Assignment-02-DCGs-and-Automata/assignment-02.pl
```

Each assignment README has example queries. The assignments were submitted as documents, so the code is stored here as `.pl` files, unchanged, comments and earlier attempts included.

---

<sub>[← Back to Symbolic Programming](../README.md) · [Year 3](../../README.md)</sub>
