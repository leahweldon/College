<sub>[← CSU34011 · Symbolic Programming](../../README.md) · [Year 3](../../../README.md)</sub>

# Assignment 02 · Definite clause grammars and automata

**CSU34011 · Symbolic Programming · Trinity College Dublin · Year 3 · Semester 1, 2023**
**Prolog**

Recognising and generating languages in Prolog, using definite clause grammars (DCGs), constraints, recursive list generation and a finite-state automaton.

## Source

[`assignment-02.pl`](assignment-02.pl)

| Problem | Predicates | Task |
|---|---|---|
| 1 | `s//0`, `a//1` | Strings of the form *u* `0` reverse(*u*) over the symbols `1`, `2`, `3` |
| 2 | `nbd//0`, `all_unique/1` | Three houses with different colours, nationalities and pets |
| 3 | `fib//0`, `fib_sequence/3` | Generating Fibonacci sequences as DCG output |
| 4 | `tran/3`, `final/1`, `accept/1`, `q0//0`, `l3/2` | A binary language defined by its third-to-last bit |

The file also has helper predicates for sequence lengths and successor numerals.

## Example queries

```bash
swipl -s assignment-02.pl
```

```prolog
?- s([2,1,0,1,2], []).
true.

?- nbd([h(red,english,snail), h(blue,japanese,jaguar), h(green,spanish,Z)], []).
Z = zebra.

?- fib(L, []).
L = [0, 1].

?- accept([0,0,Z,0,0]).
Z = 1.
```

The code and comments are as submitted. Only the file extension and line endings were changed for GitHub.

---

<sub>[← Back to Symbolic Programming](../../README.md) · [Year 3](../../../README.md)</sub>
