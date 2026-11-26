<sub>[← CSU33071 · Compiler Design I](../../README.md) · [Year 3](../../../README.md)</sub>

# Exercise 02 · Filtering comments

**CSU33071 · Compiler Design I · 2023–24 · Flex · C**

**Source:** [`comments.l`](comments.l)

A Flex lexer that removes comments from its input while leaving text inside double quotes alone. `**` starts a comment that runs to the end of the line, `{ … }` encloses a block comment, and a stray brace is reported as a syntax error.

## Concepts

- Rule order and longest-match behaviour in Flex
- Actions that discard input or echo it unchanged
- Handling quoted and unquoted text differently
- Reporting errors from inside the lexer

The rules are kept simple for the exercise: they don't handle escaped quotes or nested comments.

## Running it

```bash
flex -o lex.yy.c comments.l
cc lex.yy.c -o comments -lfl
printf 'x = 1 ** a comment\n"{ kept }"\n' | ./comments
x = 1
"{ kept }"
```

---

<sub>[← Back to Compiler Design I](../../README.md) · [Year 3](../../../README.md)</sub>
