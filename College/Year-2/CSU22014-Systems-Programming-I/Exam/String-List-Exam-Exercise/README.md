# String List — Exam Exercise

A linked-list representation of strings in C, retained from the CSU22014 Systems Programming I exam materials.

## Operations

- Allocate an empty list string or convert a C string to a linked list
- Copy and concatenate strings without sharing node ownership
- Reverse a string and search for substrings
- Release all allocated nodes and the list wrapper

## Build and verify

Run `make test` to compile and execute the supplied `mystring_main.c` checks. The curated version returned `0 errors encountered`. It also ran successfully under AddressSanitizer and UndefinedBehaviorSanitizer (leak detection disabled for the supplied test driver).

## Provenance and maintenance

The header and test driver carry their original David Gregg attribution.
