# Assignment 02 — Definite Clause Grammars and Automata

**CSU34011 · Symbolic Programming · Semester 1, 2023**

## Overview

The second assessed assignment explores **declarative language recognition and generation** in Prolog, with definite clause grammars (DCGs), relational constraints, recursive list generation and finite-state automata.

## Source

[`assignment-02.pl`](assignment-02.pl)

| Problem | Predicates | Intended subject |
|---|---|---|
| 1 | `s//0`, `a//1` | Strings of the form `u0reverse(u)` over symbols `1`, `2`, `3` |
| 2 | `nbd//0`, `all_unique/1` | Three houses with distinct colours, nationalities and pets |
| 3 | `fib//0`, `fib_sequence/3` | Generating Fibonacci sequences via DCG-style output lists |
| 4 | `tran/3`, `final/1`, `accept/1`, `q0//0`, `l3/2` | Recognising a binary language with a specified third-to-last bit |

The source also includes helper predicates used for sequence lengths and symbolic successor numerals.

## Try the coursework

Open SWI-Prolog from this folder and load the source:

```bash
swipl -s assignment-02.pl
```

Representative exercise queries from the assignment brief include:

```prolog
?- s([2,1,0,1,2], []).
?- nbd([h(red,english,snail), h(blue,japanese,jaguar), h(green,spanish,Z)], []).
?- fib(L, []).
?- accept([0,0,Z,0,0]).
```

## Archival status

Existing code, comments and attempted grammar rules were preserved; only the file extension, byte-order mark and line endings were normalised for GitHub.
