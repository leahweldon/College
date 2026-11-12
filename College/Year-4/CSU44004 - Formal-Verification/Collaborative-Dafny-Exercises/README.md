# Dafny — String and substring algorithms

**Collaborative exercise · Leah Weldon and Martha Ryan · 2024–2025**

This source explores four related problems involving string prefixes and contiguous substrings. It was developed as collaborative coursework in Dafny, a programming language designed to support specification and deductive verification.

## Source

[**`strings1.dfy` — String algorithms**](strings1.dfy)

| Method | Intended behaviour |
|---|---|
| `isPrefix` | Determine whether a candidate string is a prefix of another string |
| `isSubstring` | Search for a contiguous substring by checking prefixes of successive suffixes |
| `haveCommonKSubstring` | Check whether two strings share a substring of a specified length |
| `maxCommonSubstringLength` | Explore possible lengths to determine the longest shared substring |

The implementation uses string slices, loops and calls between methods to build increasingly complex operations from the prefix check.

## Verification scope

These are **algorithmic implementations**, not a complete set of formally proved string properties. The retained file does not contain method contracts (`requires` / `ensures`) or loop invariants sufficient to support a claim of functional correctness verification.

The source attribution identifies **Leah Weldon and Martha Ryan** as collaborators. The shared authorship is retained here.

[← Module overview](../README.md)
