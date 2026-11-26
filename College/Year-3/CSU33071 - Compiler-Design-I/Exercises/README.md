<sub>[← CSU33071 · Compiler Design I](../README.md) · [Year 3](../../README.md)</sub>

# Practical exercises

**CSU33071 · Compiler Design I · Trinity College Dublin · Year 3 · 2023–24**
**Flex · Bison · C**

Six practical exercises, building up from pattern matching with **Flex** to grammars and expression evaluation with **Bison**.

| Exercise | Focus | Source |
|---|---|---|
| [01 · Even numbers](01-Even-Numbers/README.md) | Counting even integers with a Flex lexer | [`even.l`](01-Even-Numbers/even.l) |
| [02 · Comments](02-Comments/README.md) | Filtering comments while keeping quoted text | [`comments.l`](02-Comments/comments.l) |
| [03 · Registration plates](03-Registration-Plates/README.md) | Matching Irish registration plates and working out a car's age | [`Plates.l`](03-Registration-Plates/Plates.l) |
| [04 · Roman numerals](04-Roman-Numerals/README.md) | Tokenising and parsing Roman numerals | [`roman.l`](04-Roman-Numerals/roman.l), [`roman.y`](04-Roman-Numerals/roman.y) |
| [05 · Roman calculator](05-Roman-Calculator/README.md) | Arithmetic on Roman numerals, with Roman output | [`romcalc.l`](05-Roman-Calculator/romcalc.l), [`romcalc.y`](05-Roman-Calculator/romcalc.y) |
| [06 · Calculator with variables](06-Calculator-With-Variables/README.md) | Expressions, assignment and variable lookup | [`calcwithvariables.l`](06-Calculator-With-Variables/calcwithvariables.l), [`calcwithvariables.y`](06-Calculator-With-Variables/calcwithvariables.y) |

All six build and run with Flex 2.6.4, Bison 3.8 and GCC (checked in 2026).

## File types

- **`.l`**: Flex lexer specifications, where regular expressions match tokens and trigger actions.
- **`.y`**: Bison grammar specifications, where production rules evaluate expressions and set operator precedence.
- **`.sh`**: a build-and-run script for the first exercise.

## Building a lexer and parser pair

```bash
bison -d -o roman.tab.c roman.y
flex -o lex.yy.c roman.l
cc roman.tab.c lex.yy.c -o roman -lfl
```

Lexer-only exercises skip the Bison step. Each exercise README has its own commands and example input.

## Results

Screenshots of CodeMark results for two of the exercises are in [Evidence](../Evidence/README.md). See the [provenance notes](PROVENANCE.md) for sources.

---

<sub>[← Back to Compiler Design I](../README.md) · [Year 3](../../README.md)</sub>
