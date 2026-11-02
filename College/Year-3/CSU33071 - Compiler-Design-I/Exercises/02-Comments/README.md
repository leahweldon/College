# Exercise 02 - Lexical Filtering and Comments

**Source:** [`comments.l`](comments.l)

This Flex specification explores recognising selected character sequences, suppressing comment-like input, preserving double-quoted text and reporting selected brace characters as syntax errors.

## Concepts

- Rule ordering and regular-expression matching in Flex.
- Lexical actions that consume or echo matched input.
- Different treatment of quoted and unquoted sequences.
- Reporting lexical errors from scanner actions.

The patterns are an exercise-specific attempt, not a full language-aware comment lexer. In particular, the broad quoted-string rule and simplified patterns do not implement escaping or nested-language syntax reliably.

## Running

A typical standalone Flex build uses a toolchain-provided Flex runtime:

```bash
flex -o lex.yy.c comments.l
cc lex.yy.c -o comments -lfl
./comments
```
