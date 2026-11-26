<sub>[← CSU22014 · Systems Programming I](../../README.md) · [Year 2](../../../README.md)</sub>

# Hash tables

**CSU22014 · Systems Programming I · Trinity College Dublin · Year 2 · 2022–23**  
**C · GCC · Make**

A hash table of strings, with a linked list in each bucket to handle collisions. It supports insertion, lookup, removal and counting.

## Build and run

```bash
gcc -std=c11 -Wall -Wextra -Werror -I. test_files/listset-main.c listset.c -o listset
gcc -std=c11 -Wall -Wextra -Werror -I. test_files/hashtable-main.c hashtable.c listset.c -o hashtable
```

Run either program with `+ word` to add, `- word` to remove and `=` to print, e.g. `./hashtable + apple + pear =`. Both build cleanly with all warnings as errors (checked in 2026).

The `test_files/` folder has the course's test drivers and test cases.

---

<sub>[← Back to Systems Programming I](../../README.md) · [Year 2](../../../README.md)</sub>
