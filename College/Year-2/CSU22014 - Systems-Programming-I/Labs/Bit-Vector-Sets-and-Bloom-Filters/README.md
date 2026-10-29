# Bit Vector Sets and Bloom Filters

C coursework for **CSU22014 – Systems Programming I** at Trinity College Dublin. This lab implements integer sets and a Bloom filter using two hash functions.

## Contents

- `bitset.c` / `bitset.h`: set creation, membership, insertion, removal, union, intersection and cardinality
- `bloom.c` / `bloom.h`: Bloom filter construction, insertion, lookup and set operations
- `test_files/`: the supplied C test driver, input fixtures and expected outputs
- `Makefile`: original lab build/test workflow
- `bloom-regression-test.c`: additional check for the two-hash membership condition

## Build and test

```sh
make
```

For a stricter compilation and the additional regression test:

```sh
gcc -Wall -Wextra -Werror -std=c11 -o filter test_files/main.c bitset.c bloom.c -I. -lm
gcc -Wall -Wextra -Werror -std=c11 -o bloom-regression-test bloom-regression-test.c bitset.c bloom.c -I.
./bloom-regression-test
```

## Maintenance note

The Bloom lookup requires both hash positions to be present, and the hash calculation preserves the original 32-bit result mapping using defined unsigned arithmetic to avoid signed-overflow undefined behaviour.
