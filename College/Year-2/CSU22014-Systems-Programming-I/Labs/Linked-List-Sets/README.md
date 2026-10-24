# Linked List Sets

A C implementation of a string-valued set backed by a singly linked list, recovered from CSU22014 Systems Programming I coursework.

Supports creation, lookup, insertion without duplicates, removal, union, intersection, cardinality and printing. The input strings are borrowed; callers own and must keep them alive while they remain in the set. The supplied API has no destructor; the regression test frees nodes explicitly.

## Build and run

```bash
gcc -std=c11 -Wall -Wextra -Werror listset.c listset-main.c -o listset
./listset + apple + pear = - apple =
```

## Regression tests

```bash
gcc -std=c11 -Wall -Wextra -Werror listset.c listset-test.c -o listset-test
./listset-test
```
