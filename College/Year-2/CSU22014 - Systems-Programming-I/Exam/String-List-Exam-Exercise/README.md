<sub>[← CSU22014 · Systems Programming I](../../README.md) · [Year 2](../../../README.md)</sub>

# String list · Exam exercise

**CSU22014 · Systems Programming I · Trinity College Dublin · Year 2 · 2022–23**  
**C · GCC · Make**

Strings stored as linked lists of characters, written for the module's exam.

## Operations

- Create an empty string, or convert a C string into a list
- Copy and concatenate strings, each with its own nodes
- Reverse a string and search for a substring
- Free every node and the list itself

## Build and test

```bash
make test
```

The test driver reports `0 errors encountered`, and the code also runs cleanly under AddressSanitizer and UndefinedBehaviorSanitizer. The header and test driver were written by David Gregg, the module's lecturer, and carry his credit.

---

<sub>[← Back to Systems Programming I](../../README.md) · [Year 2](../../../README.md)</sub>
