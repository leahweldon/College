# Exercise 01 - Even-Number Counter

A Flex lexer that reads integer tokens and counts those divisible by two. It ignores other input characters and prints the final count on a separate line.

**Source:** [`even.l`](even.l) · **Helper:** [`compile_and_run.sh`](compile_and_run.sh)

## Implementation

The lexer uses `[0-9]+` to recognise unsigned integer sequences, `atoi` to convert them to integers, and a counter incremented for values where `num % 2 == 0`.

For example, input `12 3 4 9` is intended to produce `2`.

On a system with Flex and a C compiler:

```bash
flex -o lex.yy.c even.l
cc lex.yy.c -o even
printf '12 3 4 9\n' | ./even
```

The original helper script invokes `lex` and links with `-ll`; its portability depends on the installed toolchain.

## Retained results

A [CodeMark results screenshot](../../Evidence/even-codemark-results.png) shows three successful test cases for a submission of this exercise.

## Limitations

The historical implementation uses `atoi` and accepts non-negative digit sequences rather than implementing fully validated signed-integer input. The source is preserved unchanged.
