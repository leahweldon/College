
# Symbolic Programming — Assignments

**Module:** CSU34011 — Symbolic Programming  
**Institution:** Trinity College Dublin  
**Academic Year:** 2023–2024  
**Language:** Prolog

## Overview

This directory contains coursework for CSU34011 — Symbolic Programming, exploring symbolic computation, declarative programming, recursion, definite clause grammars, logical constraints, and finite-state automata.

The assignments demonstrate how problems can be modelled using logical relationships and recursive rules rather than conventional imperative algorithms.

Original coursework was recovered from retained documents and converted into `.pl` source files for easier navigation, inspection, and execution.

## Coursework

| Assignment | Focus | Source |
|---|---|---|
| [Assignment 01 — Recursive Arithmetic](Assignment-01-Recursive-Arithmetic/README.md) | Symbolic numerals, recursive arithmetic, negation, and subtraction | [`assignment-01.pl`](Assignment-01-Recursive-Arithmetic/assignment-01.pl) |
| [Assignment 02 — DCGs and Automata](Assignment-02-DCGs-and-Automata/README.md) | Grammar recognition, logical constraints, Fibonacci sequences, and finite-state machines | [`assignment-02.pl`](Assignment-02-DCGs-and-Automata/assignment-02.pl) |

### Assignment 01 - Recursive Arithmetic

The first exercise set explores arithmetic over recursively structured symbolic numerals.

Positive and negative numbers are represented using successor (`s/1`) and predecessor (`p/1`) terms, with zero as the base case.

The implementation progressively introduces:

- Recursive addition of successor numerals.
- Addition involving predecessor terms.
- Cancellation of positive and negative representations.
- Symbolic negation.
- Subtraction through recursive arithmetic.
- Compound expressions containing addition and subtraction.

**Key predicates:** `add2/3`, `add3/3`, `minus/2`, `add4/3`, `subtract/3`, `add5/3`, `subtract2/3`.

### Assignment 02 - Definite Clause Grammars and Automata

The second assignment explores declarative language recognition, generation, and logical problem-solving.

It contains four problems:

1. **String recognition:** A definite clause grammar for strings containing a central zero surrounded by a sequence and its reverse.
2. **Logical constraints:** A three-house problem involving colours, nationalities, and pets.
3. **Fibonacci sequences:** Recursive generation of lists containing consecutive Fibonacci numbers.
4. **Finite-state automata:** Recognition of a binary language using transitions, accepting states, and grammar rules.

**Key predicates:** `s//0`, `nbd/2`, `all_unique/1`, `fib/2`, `tran/3`, `final/1`, `accept/1`, `l3/2`.

## Running the Programs

The source files can be loaded using SWI-Prolog.

### Assignment 01

```bash
cd Assignment-01-Recursive-Arithmetic
swipl -s assignment-01.pl
```

### Assignment 02

```bash
cd Assignment-02-DCGs-and-Automata
swipl -s assignment-02.pl
```

After loading a source file, enter Prolog queries at the interpreter prompt.

Each assignment README provides further information about its predicates and representative queries.

## Archive Notes

The original Prolog implementations, including their comments, recursive approaches, and experimental clauses, have been preserved.

Accompanying README files were prepared retrospectively to document the original coursework.

Lecture slides, examination materials, lecturer-provided solutions, and unrelated teaching resources are intentionally excluded from this source archive.
