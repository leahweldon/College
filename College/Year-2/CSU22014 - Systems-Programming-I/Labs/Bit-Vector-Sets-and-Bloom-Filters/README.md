<sub>[← CSU22014 · Systems Programming I](../../README.md) · [Year 2](../../../README.md)</sub>

# Bit-vector sets and Bloom filters

**CSU22014 · Systems Programming I · Trinity College Dublin · Year 2 · 2022–23**  
**C · GCC · Make**

Integer sets stored as bit vectors, and a Bloom filter built on top of them using two hash functions.

## Files

- `bitset.c` / `bitset.h`: creating sets, membership, insertion, removal, union, intersection and cardinality
- `bloom.c` / `bloom.h`: building a Bloom filter, adding items, lookups and set operations
- `test_files/`: the course's test driver, inputs and expected outputs
- `Makefile`: the build and test workflow
- `bloom-regression-test.c`: an extra test of the two-hash membership check

## Build and test

```sh
make
```

All the bitset and Bloom filter tests pass (checked in 2026). For a strict build with all warnings as errors, plus the extra test:

```sh
gcc -Wall -Wextra -Werror -std=c11 -o filter test_files/main.c bitset.c bloom.c -I. -lm
gcc -Wall -Wextra -Werror -std=c11 -o bloom-regression-test bloom-regression-test.c bitset.c bloom.c -I.
./bloom-regression-test
```

A lookup reports an item as present only if both of its hash positions are set. The hash function uses unsigned 32-bit arithmetic.

---

<sub>[← Back to Systems Programming I](../../README.md) · [Year 2](../../../README.md)</sub>
