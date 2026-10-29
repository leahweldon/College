# Hash Tables — CSU22014 Systems Programming I

C coursework implementing a string-set hash table using linked-list buckets, including collision handling, insertion, lookup, removal and cardinality. The supplied command-line test drivers and test input/output fixtures are retained.

## Compile

```bash
gcc -std=c11 -Wall -Wextra -Werror -I. test_files/listset-main.c listset.c -o listset
gcc -std=c11 -Wall -Wextra -Werror -I. test_files/hashtable-main.c hashtable.c listset.c -o hashtable
```

Run either program with `+ word`, `- word` and `=` arguments, e.g. `./hashtable + apple =`.

## Maintenance note

The empty starter copy and generated files are excluded. Supplied tests demonstrate selected behaviour, not exhaustive correctness.
