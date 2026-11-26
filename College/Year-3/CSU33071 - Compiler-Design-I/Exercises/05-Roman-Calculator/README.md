<sub>[← CSU33071 · Compiler Design I](../../README.md) · [Year 3](../../../README.md)</sub>

# Exercise 05 · Roman numeral calculator

**CSU33071 · Compiler Design I · 2023–24 · Flex · Bison · C**

**Sources:** [`romcalc.l`](romcalc.l) · [`romcalc.y`](romcalc.y)

Extends the [Roman numeral parser](../04-Roman-Numerals/README.md) into a calculator: it evaluates arithmetic on Roman numerals and prints the result in Roman numerals.

## Design

- The lexer recognises numerals, `+ - * /`, braces for grouping and line ends, and rejects a range of malformed numerals.
- The grammar handles addition, subtraction, multiplication, division (integer) and unary minus.
- A helper function converts the result back to Roman numerals, printing `Z` for zero and a leading `-` for negatives.

## Running it

```bash
bison -d -o romcalc.tab.c romcalc.y
flex -o lex.yy.c romcalc.l
cc romcalc.tab.c lex.yy.c -o romcalc -lfl
printf 'X+V\n{X+V}*II\nV-X\n' | ./romcalc
XV
XXX
-V
```

## Credit

The decimal-to-Roman conversion routine is based on the GeeksforGeeks article *Converting Decimal Number Lying Between 1 to 3999 to Roman Numerals*, credited in a comment in `romcalc.y`.

---

<sub>[← Back to Compiler Design I](../../README.md) · [Year 3](../../../README.md)</sub>
