<sub>[← CSU33071 · Compiler Design I](../README.md) · [Year 3](../../README.md)</sub>

# Exam practice

**CSU33071 · Compiler Design I · 2023–24 · Flex · Bison · C**

**Sources:** [`ex2.l`](ex2.l) · [`ex2.y`](ex2.y)

A calculator written while practising for the exam. It evaluates integer arithmetic line by line, with square brackets for grouping and unary minus. The exam papers themselves aren't included.

## Running it

```bash
bison -d -o ex2.tab.c ex2.y
flex -o lex.yy.c ex2.l
cc ex2.tab.c lex.yy.c -o ex2 -lfl
printf '3+[4*2]\n-5+1\n' | ./ex2
11
-4
```

---

<sub>[← Back to Compiler Design I](../README.md) · [Year 3](../../README.md)</sub>
