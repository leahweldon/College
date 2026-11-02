# Compiler Design I - Practical Exercises

**Module:** CSU33071 — Compiler Design I  
**Institution:** Trinity College Dublin  
**Academic year:** 2023–2024  
**Technologies:** Flex, Bison and C

## Overview

This directory preserves six practical exercises recovered from the original coursework folder labelled *Ungraded Assignments*. The exercises progress from lexical pattern matching with **Flex** to grammars and expression evaluation with **Bison**.

| Exercise | Focus | Source |
|---|---|---|
| [01 — Even numbers](01-Even-Numbers/README.md) | Count even integer tokens with a Flex lexer | [`even.l`](01-Even-Numbers/even.l) |
| [02 — Comments](02-Comments/README.md) | Recognise and filter patterns while preserving quoted text | [`comments.l`](02-Comments/comments.l) |
| [03 — Registration plates](03-Registration-Plates/README.md) | Pattern matching and date-related logic for Irish plates | [`Plates.l`](03-Registration-Plates/Plates.l) |
| [04 — Roman numerals](04-Roman-Numerals/README.md) | Flex tokenisation and Bison parsing of Roman numerals | [`roman.l`](04-Roman-Numerals/roman.l), [`roman.y`](04-Roman-Numerals/roman.y) |
| [05 — Roman calculator](05-Roman-Calculator/README.md) | Arithmetic grammar with Roman numeral input/output | [`romcalc.l`](05-Roman-Calculator/romcalc.l), [`romcalc.y`](05-Roman-Calculator/romcalc.y) |
| [06 — Calculator with variables](06-Calculator-With-Variables/README.md) | Expression grammar, assignment and variable lookup | [`calcwithvariables.l`](06-Calculator-With-Variables/calcwithvariables.l), [`calcwithvariables.y`](06-Calculator-With-Variables/calcwithvariables.y) |

## Tools and file formats

- **`.l`**: Flex lexer specifications. Regular expressions identify lexemes and execute matching actions.
- **`.y`**: Bison grammar specifications. Production rules can evaluate expressions and define operator precedence.
- **`.sh`**: A retained helper script accompanying the even-number exercise.

On a machine with Flex, Bison and a C compiler installed, the usual workflow for a lexer/parser pair is:

```bash
bison -d -o roman.tab.c roman.y
flex -o lex.yy.c roman.l
cc roman.tab.c lex.yy.c -o roman -lfl
```

These are illustrative tool commands, **not evidence that every archived exercise compiles or runs unmodified**. Some programs retain draft rules and portability limitations from 2024; consult each exercise README before running.

## Evidence

Recovered CodeMark results are stored separately in [Evidence](../Evidence/README.md). They support specific exercise submissions, not an overall module result.

## Preservation

The accompanying READMEs are retrospective descriptions; see [provenance](PROVENANCE.md).
