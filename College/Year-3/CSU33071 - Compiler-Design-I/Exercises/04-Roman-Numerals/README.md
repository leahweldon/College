# Exercise 04 - Roman Numeral Parser

**Sources:** [`roman.l`](roman.l) · [`roman.y`](roman.y)

This exercise combines a **Flex lexer** that classifies Roman numeral tokens with a **Bison parser** that attempts to convert sequences of these tokens into numerical values.

## Design

- The lexer assigns numeric values to Roman symbols and selected subtractive pairs, including `IV`, `IX`, `XL`, `XC`, `CD` and `CM`.
- The grammar reduces sequences of numeric tokens using semantic actions.
- Regular-expression patterns attempt to reject malformed numeral input.

The original grammar contains an empty alternative for `letters`; some token-type and malformed-input cases may not behave as intended. The lexer and parser are retained as written, rather than represented as a fully validated Roman numeral converter.

## Toolchain

The intended build process involves Bison generating `roman.tab.c` and `roman.tab.h`, followed by Flex generating `lex.yy.c`. The two generated C files are then compiled together.
