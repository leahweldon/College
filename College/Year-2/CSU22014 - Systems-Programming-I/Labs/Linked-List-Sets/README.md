<sub>[← CSU22014 · Systems Programming I](../../README.md) · [Year 2](../../../README.md)</sub>

# Linked-list sets

**CSU22014 · Systems Programming I · Trinity College Dublin · Year 2 · 2022–23**  
**C · GCC · Make**

A set of strings stored in a singly linked list, with creation, lookup, insertion without duplicates, removal, union, intersection, cardinality and printing. The set stores pointers to the caller's strings rather than copies, so the strings must stay valid while they're in the set.

## Build and run

```bash
gcc -std=c11 -Wall -Wextra -Werror listset.c listset-main.c -o listset
./listset + apple + pear = - apple =
```

## Tests

```bash
gcc -std=c11 -Wall -Wextra -Werror listset.c listset-test.c -o listset-test
./listset-test
```

The tests pass, and free the nodes they create (checked in 2026).

---

<sub>[← Back to Systems Programming I](../../README.md) · [Year 2](../../../README.md)</sub>
