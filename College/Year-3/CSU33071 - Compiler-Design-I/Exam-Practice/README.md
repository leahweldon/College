# Compiler Design I - Exam Practice

**Sources:** [`ex2.l`](ex2.l) · [`ex2.y`](ex2.y)

Two retained files that attempts a calculator grammar supporting integer literals, arithmetic operators, square-bracket grouping, unary minus and newline-delimited evaluation.

They are grouped separately from the practical exercise submissions. Exam papers and third-party answer material from the original folder are intentionally excluded.

## Build outline

The intended workflow is to generate the parser and token definitions from `ex2.y`, generate the lexer from `ex2.l`, then compile their generated C code together:

```bash
bison -d -o ex2.tab.c ex2.y
flex -o lex.yy.c ex2.l
cc ex2.tab.c lex.yy.c -o ex2 -lfl
```

These are illustrative commands.
