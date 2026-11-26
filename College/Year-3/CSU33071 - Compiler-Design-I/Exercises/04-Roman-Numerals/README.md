<sub>[← CSU33071 · Compiler Design I](../../README.md) · [Year 3](../../../README.md)</sub>

# Exercise 04 · Roman numeral parser

**CSU33071 · Compiler Design I · 2023–24 · Flex · Bison · C**

**Sources:** [`roman.l`](roman.l) · [`roman.y`](roman.y)

A **Flex lexer** that turns Roman numeral symbols into values, and a **Bison parser** that adds them up into a number.

## Design

- The lexer gives each symbol its value and treats the subtractive pairs `IV`, `IX`, `XL`, `XC`, `CD` and `CM` as single tokens.
- The grammar sums the token values in its semantic actions.
- Patterns in the lexer reject some malformed numerals; others, such as `IIII`, are accepted and summed.

## Running it

```bash
bison -d -o roman.tab.c roman.y
flex -o lex.yy.c roman.l
cc roman.tab.c lex.yy.c -o roman -lfl
printf 'XIV\nMCMXCIV\n' | ./roman
14
1994
```

Bison prints a warning about the empty `letters` rule, but the parser builds and runs.

---

<sub>[← Back to Compiler Design I](../../README.md) · [Year 3](../../../README.md)</sub>
