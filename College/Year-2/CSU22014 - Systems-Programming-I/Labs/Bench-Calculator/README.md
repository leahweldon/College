# Bench Calculator

C coursework for **CSU22014 – Systems Programming I**, Trinity College Dublin (Year 2, 2022–2023).

This exercise implements a stack-backed calculator for **postfix** and **infix** mathematical expressions, including operator precedence and parentheses. The supplied assessment driver, Makefile, and test fixtures are retained to make the original lab reproducible.

## Files

- `stack.c` / `stack.h`: double-valued stack operations.
- `postfix.c` / `postfix.h`: postfix expression evaluation.
- `infix.c` / `infix.h`: infix expression evaluation.
- `test_files/`: original test driver, stack test, and expression inputs and expected outputs.
- `Makefile`: provided build and test harness.
- `Readme.md`: supplied coursework instructions.

## Build and test

From this directory, on a Unix-like system with GCC and Make:

```bash
make
```

This runs the supplied **eight postfix and eight infix tests** and writes `results.txt` locally. The provided Makefile does not return a failing shell status for every individual test failure: check its printed test results or `results.txt` too. 

The original provided test harness is preserved. The curated `infix.c` removes an unused local variable that generated a compiler warning, without changing the tested calculator behaviour.

## Academic archive

Source originates from the original university lab ZIP and has been organised for a public academic portfolio. Test fixtures and supplied instructions remain with the implementation.
