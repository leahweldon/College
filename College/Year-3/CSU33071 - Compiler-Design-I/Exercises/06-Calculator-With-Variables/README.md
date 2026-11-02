# Exercise 06 - Calculator with Variables

**Sources:** [`calcwithvariables.l`](calcwithvariables.l) · [`calcwithvariables.y`](calcwithvariables.y)

This Flex/Bison exercise introduces a small expression grammar supporting assignment statements, variable references and output statements.

## Grammar features

- Tokenising operators, single-letter variable identifiers, numbers and statement delimiters.
- Parsing assignment statements using `:=` and a terminating semicolon.
- Combining addition/subtraction at the expression level with multiplication/division at the factor level.
- Evaluating expressions and storing values in a variable table.

## Toolchain

The intended implementation combines Bison-generated parser code with a Flex-generated lexer and a C runtime.