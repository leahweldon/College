<sub>[← CSU22014 · Systems Programming I](../../README.md) · [Year 2](../../../README.md)</sub>

# Bench calculator

**CSU22014 · Systems Programming I · Trinity College Dublin · Year 2 · 2022–23**  
**C · GCC · Make**

A stack-based calculator in C that evaluates **postfix** and **infix** expressions, with operator precedence and brackets.

## Files

- `stack.c` / `stack.h`: a stack of doubles
- `postfix.c` / `postfix.h`: postfix evaluation
- `infix.c` / `infix.h`: infix evaluation, converting to postfix with operator precedence
- `test_files/`: the course's test driver, a stack test, and test expressions with expected results
- `Makefile`: builds everything and runs the tests
- `Readme.md`: the lab instructions

## Build and test

```bash
make
```

This runs the eight postfix and eight infix tests and writes `results.txt`. All the tests pass (checked in 2026). One unused variable was removed from `infix.c` to silence a compiler warning.

---

<sub>[← Back to Systems Programming I](../../README.md) · [Year 2](../../../README.md)</sub>
