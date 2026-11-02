
# CSU34011 – Symbolic Programming

Coursework completed for **CSU34011 – Symbolic Programming**, Year 3 Computer Science, at **Trinity College Dublin** during the 2023–2024 academic year.

## Overview

Symbolic Programming introduces a declarative approach to computation using **Prolog**, a logic programming language in which programs are expressed through facts, rules, and relationships.

Unlike imperative programming, where computation is described through sequences of instructions, logic programming focuses on defining relationships between values and using inference to determine solutions.

The module explores the foundations of symbolic computation, including unification, recursion, backtracking, structured terms, definite clause grammars, and formal language recognition.

The practical coursework applies these concepts to symbolic arithmetic, logical constraints, recursive sequence generation, and finite-state automata.

## Topics Covered

- Declarative and logic programming
- Prolog syntax, facts, rules, and queries
- Logical inference and resolution
- Unification and variable binding
- Recursive predicates and pattern matching
- Backtracking and search
- Clause ordering and the cut operator
- Lists and recursive list processing
- Structured terms and symbolic representations
- Recursive arithmetic over symbolic numerals
- Negation and subtraction using logical relationships
- Definite clause grammars (DCGs)
- Difference lists and grammar-based generation
- Constraint-based reasoning
- Finite-state automata
- State transitions and acceptance conditions
- Formal language recognition
- Recursive sequence generation

## Technology

| Category | Technology |
|---|---|
| Programming Language | Prolog |
| Interpreter | SWI-Prolog |
| Programming Paradigm | Declarative / Logic Programming |
| Core Techniques | Unification, Recursion, Backtracking, Pattern Matching |
| Grammar Processing | Definite Clause Grammars |
| Applications | Symbolic Arithmetic, Language Recognition, Constraint Solving, Automata |

## Repository Contents

The repository contains two sets of Prolog coursework, each organised with its original source and dedicated technical documentation.

| Assignment | Description |
|---|---|
| [Assignment 01 — Recursive Arithmetic](Assignments/Assignment-01-Recursive-Arithmetic/README.md) | Recursive arithmetic using symbolic numerals, including addition, negation, and subtraction |
| [Assignment 02 — DCGs and Automata](Assignments/Assignment-02-DCGs-and-Automata/README.md) | Declarative grammars, logical constraints, Fibonacci sequence generation, and finite-state language recognition |

**[Browse all assignments](Assignments/README.md)**

## Assignment 01 - Recursive Arithmetic

The first assignment explores how numerical operations can be represented through symbolic terms and recursive relationships, without depending on conventional integer arithmetic.

### Symbolic Number Representation

The coursework uses recursively structured terms to represent integers:

```prolog
0
s(0)
s(s(0))
p(0)
p(p(0))
```

In this representation:

- `0` is the base numeral.
- `s(X)` represents the successor of `X`.
- `p(X)` represents the predecessor of `X`.

For example, `s(s(0))` represents positive two, while `p(p(0))` represents negative two.

Arithmetic is implemented by recursively manipulating these structures.

### Implementation

| Predicate | Purpose |
|---|---|
| `add2/3` | Recursive addition using successor terms and compound expressions |
| `add3/3` | Extends addition to predecessor terms and cancellation |
| `minus/2` | Symbolic negation of numeral expressions |
| `add4/3` | Addition involving explicit unary negation |
| `subtract/3` | Subtraction expressed through symbolic operations |
| `add5/3` | Addition involving compound subtraction expressions |
| `subtract2/3` | Extended handling of subtraction expressions |

The implementation explores how familiar numerical operations can be reformulated as declarative relations over recursively defined data structures.

It also illustrates the practical consequences of clause ordering, recursive evaluation, and cuts in Prolog programs.

**Source:** [`assignment-01.pl`](Assignments/Assignment-01-Recursive-Arithmetic/assignment-01.pl)

**Documentation:** [Assignment 01 — Recursive Arithmetic](Assignments/Assignment-01-Recursive-Arithmetic/README.md)

## Assignment 02 - Definite Clause Grammars and Automata

The second assignment applies Prolog to formal languages, logical constraints, recursive sequences, and finite-state computation.

### Problem 1 - String Recognition

Defines a definite clause grammar for strings of the form:

```text
u 0 reverse(u)
```

Here, `u` is a sequence of symbols from the alphabet `{1, 2, 3}`, and the symbols following the central zero appear in reverse order.

This explores recursive grammar definitions and declarative string recognition.

### Problem 2 - Logical Constraints

Models a three-house problem involving three categories of attributes:

- Colours: red, blue, and green.
- Nationalities: English, Spanish, and Japanese.
- Pets: snail, jaguar, and zebra.

The implementation combines domain membership with uniqueness constraints to represent valid arrangements of house attributes.

This demonstrates how combinatorial problems can be expressed through logical relationships.

### Problem 3 - Fibonacci Sequences

Explores recursive generation of Fibonacci sequences represented as Prolog lists.

The implementation uses the recurrence relation:

\[
F_n = F_{n-1} + F_{n-2}
\]

with initial values:

\[
F_0 = 0,\qquad F_1 = 1
\]

The exercise demonstrates recursive sequence construction and arithmetic evaluation within a declarative program.

### Problem 4 - Finite-State Automata

Implements transition rules and accepting states for a language of binary strings.

The coursework includes:

- State-transition predicates.
- Accepting-state definitions.
- Recursive processing of input symbols.
- Grammar-based representations of the language.
- Symbolic successor numerals for representing string lengths.

This connects Prolog programming with concepts from formal language theory and automata.

### Key Predicates

| Predicate | Purpose |
|---|---|
| `s//0` | Recursive grammar recognition |
| `a//1` | Terminal symbol recognition |
| `nbd/2` | Three-house attribute constraints |
| `all_unique/1` | Verifying uniqueness within lists |
| `fib/2` | Recursive Fibonacci sequence generation |
| `tran/3` | Finite-state transition relationships |
| `final/1` | Accepting-state definitions |
| `accept/1` | Automaton-based string recognition |
| `l3/2` | Language membership with symbolic length representation |

**Source:** [`assignment-02.pl`](Assignments/Assignment-02-DCGs-and-Automata/assignment-02.pl)

**Documentation:** [Assignment 02 — DCGs and Automata](Assignments/Assignment-02-DCGs-and-Automata/README.md)

## Running the Coursework

The original source files are organised into separate assignment directories.

### Requirements

- SWI-Prolog
- A terminal or compatible Prolog development environment

### Assignment 01

Navigate to the first assignment directory and run:

```bash
swipl -s assignment-01.pl
```

### Assignment 02

Navigate to the second assignment directory and run:

```bash
swipl -s assignment-02.pl
```

Queries can then be entered at the Prolog interpreter prompt.

The source is preserved as historical coursework. The programs have not undergone comprehensive regression testing, and their behaviour may not fully satisfy every exercise requirement.

## Academic Context

**University:** Trinity College Dublin  
**Degree:** Computer Science  
**Module:** CSU34011 – Symbolic Programming  
**Academic Year:** 2023–2024  
**Year:** 3

## Archive Note

This directory forms part of a personal academic archive documenting coursework completed during the Computer Science degree at Trinity College Dublin.

The accompanying README files were written retrospectively to provide technical context, explain the underlying concepts, and support navigation.

Lecture notes, assignment solution sheets, examination materials, and unrelated teaching resources have not been included.

The repository is intended to preserve and document historical academic work rather than present the coursework as a maintained or formally verified software package.
