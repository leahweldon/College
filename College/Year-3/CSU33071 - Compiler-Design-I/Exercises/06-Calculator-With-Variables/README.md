<sub>[← CSU33071 · Compiler Design I](../../README.md) · [Year 3](../../../README.md)</sub>

# Exercise 06 · Calculator with variables

**CSU33071 · Compiler Design I · 2023–24 · Flex · Bison · C**

**Sources:** [`calcwithvariables.l`](calcwithvariables.l) · [`calcwithvariables.y`](calcwithvariables.y)

A small language with assignment statements, single-letter variables and a `print` statement.

## Grammar

- Tokens for operators, single-letter variables, numbers, `print` and the statement terminator `;`
- Assignment with `:=`
- Addition and subtraction at the expression level, multiplication and division at the factor level, so precedence comes from the grammar itself
- A table of 26 variables that statements read from and write to

## Running it

```bash
bison -d -o calcwithvariables.tab.c calcwithvariables.y
flex -o lex.yy.c calcwithvariables.l
cc calcwithvariables.tab.c lex.yy.c -o calc -lfl
printf 'a := 3 + 4;\nb := a * 2;\nprint b;\n' | ./calc
14
```

---

<sub>[← Back to Compiler Design I](../../README.md) · [Year 3](../../../README.md)</sub>
