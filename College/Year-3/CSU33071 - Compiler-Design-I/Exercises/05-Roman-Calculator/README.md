# Exercise 05 - Roman Numeral Calculator

**Sources:** [`romcalc.l`](romcalc.l) · [`romcalc.y`](romcalc.y)

A lexer/parser exercise that extends Roman numeral recognition with arithmetic expressions and converts numerical results back into Roman numeral symbols.

## Design

- The Flex specification recognises Roman numeral tokens, arithmetic operators, grouping braces and end-of-line markers.
- The Bison grammar handles addition, subtraction, multiplication, division and unary minus.
- A helper function converts calculated integer values into Roman numeral output, using `Z` for zero.
- The lexer contains checks for a selection of malformed Roman numeral sequences.

The original parser's precedence declarations and simplified Roman-numeral validation should not be treated as a complete arithmetic-language specification.

## Attribution

The original `romcalc.y` file cites the GeeksforGeeks article *Converting Decimal Number Lying Between 1 to 3999 to Roman Numerals* as a source for its output-conversion routine. The source comment is preserved.

## Build outline

```bash
bison -d -o romcalc.tab.c romcalc.y
flex -o lex.yy.c romcalc.l
cc romcalc.tab.c lex.yy.c -o romcalc -lfl
```

Requires an appropriately configured Flex/Bison/C toolchain.
