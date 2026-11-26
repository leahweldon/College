<sub>[← CSU33071 · Compiler Design I](../../README.md) · [Year 3](../../../README.md)</sub>

# Exercise 03 · Irish registration plates

**CSU33071 · Compiler Design I · 2023–24 · Flex · C**

**Source:** [`Plates.l`](Plates.l)

A Flex lexer that recognises Irish registration plates and prints how old each car is from the year in the plate, or `INVALID`. It handles both the two-digit year format and the three-digit format used since 2013, and checks the county code.

## How it works

- Regular-expression macros define the year, county and serial-number parts.
- Rule actions read the year digits and print the car's age or `INVALID`.
- `CURRENT_YEAR` is set to 2024, the year of the assignment.

## Running it

```bash
flex -o lex.yy.c Plates.l
cc lex.yy.c -o plates -lfl
printf '231-D-1234\n12-KK-99\n' | ./plates
1
12
```

## Result

The [CodeMark screenshot](../../Evidence/registration-plates-codemark-results.png) shows this attempt scored **100%**.

---

<sub>[← Back to Compiler Design I](../../README.md) · [Year 3](../../../README.md)</sub>
