<sub>[← CSU44004 · Formal Verification](../README.md) · [Year 4](../../README.md)</sub>

# Dafny · String and substring algorithms

**CSU44004 · Formal Verification · Trinity College Dublin · Year 4 · 2024–25**
**Dafny · Leah Weldon and Martha Ryan**

Four related string problems, written together with Martha Ryan in Dafny, a language built for writing programs alongside their specifications.

## Source

[**`strings1.dfy`**](strings1.dfy)

| Method | Purpose |
|---|---|
| `isPrefix` | Checks whether one string is a prefix of another |
| `isSubstring` | Finds a contiguous substring by checking for it as a prefix of each suffix |
| `haveCommonKSubstring` | Checks whether two strings share a substring of a given length |
| `maxCommonSubstringLength` | Finds the length of the longest shared substring |

Each method builds on the one before it, using string slices, loops and method calls, starting from the prefix check.

---

<sub>[← Back to Formal Verification](../README.md) · [Year 4](../../README.md)</sub>
