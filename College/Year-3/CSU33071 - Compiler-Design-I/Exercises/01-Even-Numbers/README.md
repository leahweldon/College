<sub>[← CSU33071 · Compiler Design I](../../README.md) · [Year 3](../../../README.md)</sub>

# Exercise 01 · Even-number counter

**CSU33071 · Compiler Design I · 2023–24 · Flex · C**

A Flex lexer that reads integers, counts the even ones, ignores everything else and prints the count.

**Source:** [`even.l`](even.l) · **Script:** [`compile_and_run.sh`](compile_and_run.sh)

## How it works

The rule `[0-9]+` matches each integer, `atoi` converts it, and a counter goes up whenever `num % 2 == 0`. Only non-negative integers are matched, since a minus sign isn't part of the pattern.

## Running it

```bash
flex -o lex.yy.c even.l
cc lex.yy.c -o even
printf '12 3 4 9\n' | ./even
2
```

`compile_and_run.sh` does the same with `lex` and `-ll`, which works on macOS.

## Result

The [CodeMark screenshot](../../Evidence/even-codemark-results.png) shows the submission passing all three test cases.

---

<sub>[← Back to Compiler Design I](../../README.md) · [Year 3](../../../README.md)</sub>
