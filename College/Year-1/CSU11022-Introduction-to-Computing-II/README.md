# CSU11022 – Introduction to Computing II

Coursework completed for **CSU11022 – Introduction to Computing II** during Year 1 of Computer Science at **Trinity College Dublin**.

## Overview

This module continued the low-level computing work introduced in CSU11021, using ARM assembly to explore arrays, subroutines, recursion, IEEE-754 floating-point representation, memory-mapped I/O and interrupts.

## Topics Covered

- ARM assembly programming
- One- and two-dimensional arrays
- Stack-based expression evaluation
- Subroutines and calling conventions
- Recursion and quicksort
- IEEE-754 floating-point representation
- Software floating-point arithmetic
- Memory-mapped I/O
- GPIO configuration
- SysTick timer interrupts
- External interrupts

## Technology

- **Language:** ARM Assembly
- **Architecture:** ARM Cortex-M4
- **Instruction set:** Thumb / Thumb-2

## Repository Contents

### Assignments

| # | Assignment | Focus |
|---:|---|---|---|
| 1 | [`arraymove`](Assignments/01-arraymove/arraymove.s) | Moving an element within an array while shifting intervening elements
| 2 | [`subarray`](Assignments/02-subarray/subarray.s) | Detecting a smaller square matrix within a larger matrix
| 3 | [`expressions`](Assignments/03-expressions/expressions.s) | Evaluating reverse-Polish-notation expressions using a stack
| 4 | [`subroutines`](Assignments/04-subroutines/subroutines.s) | 9×9 array access, neighbourhood averaging and blur operations
| 5 | [`recursion`](Assignments/05-recursion/recursion.s) | Recursive quicksort using partition and swap subroutines
| 6 | [`fp`](Assignments/06-floating-point/fp.s) | Decoding, normalising and encoding IEEE-754 values
| 7 | [`fpadd`](Assignments/07-floating-point-addition/fpadd.s) | Software implementation of floating-point addition
| 8 | [`io`](Assignments/08-io-interrupts/io.s) | GPIO, SysTick and external-interrupt handling

### Exercises

These are the two exercise solutions:

- [`01-06-bubble-sort`](Exercises/01-06-bubble-sort/bubblesort.s)
- [`01-07-upper-triangular-matrix`](Exercises/01-07-upper-triangular-matrix/uppertriang.s)

### Course Examples

The [`Examples`](Examples/) directory contains the **example programs** which cover areas including:

- basic subroutines and side effects
- array filling and deletion
- matrix multiplication
- string manipulation
- bit counting and powers
- GPIO output
- SysTick polling and interrupts
- external button interrupts


## Academic Context

**University:** Trinity College Dublin  
**Course:** Computer Science  
**Module:** CSU11022 – Introduction to Computing II  
**Academic Year:** 2021–2022  
**Year:** 1  
**Semester:** 2

---

> This repository is maintained as a personal academic archive. Original files reflect my level of experience at the time they were completed.
