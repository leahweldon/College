
# CSU33071 – Compiler Design I

Coursework completed for **CSU33071 – Compiler Design I**, Year 3 Computer Science, at **Trinity College Dublin** during the 2023–2024 academic year.

## Overview

Compiler Design I introduces the principles and techniques used to translate structured source text into representations that a computer can analyse and execute.

The module explores fundamental stages of language processing, focusing on **lexical analysis**, **syntactic analysis**, **formal grammars**, and **syntax-directed evaluation**.

Practical work uses **Flex** and **Bison**, two tools commonly used to implement lexical analysers and parsers. Flex applies regular-expression rules to recognise tokens, while Bison uses grammar productions and semantic actions to process structured input.

The coursework progresses from standalone lexical analysers to combined lexer/parser implementations, including Roman numeral processing and expression-based calculators.

## Topics Covered

- Compiler architecture and language-processing stages
- Lexical analysis and tokenisation
- Regular expressions and pattern matching
- Finite-state recognition
- Lexical analyser generation with Flex
- Scanner rules, actions and rule precedence
- Token classification and input validation
- Context-free grammars
- Syntax analysis and parsing
- Parser generation with Bison
- Grammar productions and semantic actions
- Operator precedence and associativity
- Syntax-directed translation and evaluation
- Arithmetic expression parsing
- Symbol tables and variable storage
- Lexical and syntactic error handling
- Integration of generated lexer and parser code
- C-based compiler tooling

## Technology

| Category | Technologies |
|---|---|
| Programming Language | C |
| Lexical Analysis | Flex / Lex |
| Parser Generation | GNU Bison / Yacc |
| Pattern Recognition | Regular Expressions |
| Grammar Representation | Context-Free Grammars |
| Source Formats | `.l`, `.y`, `.c` |
| Compilation | C Compiler and Flex Runtime |
| Development Environment | Command-Line Toolchain |

## Repository Contents

The module is organised into three sections:

| Section | Description |
|---|---|
| [Practical Exercises](Exercises/README.md) | Six lexical-analysis and parsing exercises, with source files and individual technical documentation |
| [Exam Practice](Exam-Practice/README.md) | A retained Flex/Bison expression-parser exercise |
| [Submission Evidence](Evidence/README.md) | CodeMark screenshots documenting results for two exercises |

### Practical Exercises

| Exercise | Focus | Source |
|---|---|---|
| [01 — Even Numbers](Exercises/01-Even-Numbers/README.md) | Lexical recognition and counting of even integers | [`even.l`](Exercises/01-Even-Numbers/even.l) |
| [02 — Comments](Exercises/02-Comments/README.md) | Lexical filtering, quoted text and character-pattern recognition | [`comments.l`](Exercises/02-Comments/comments.l) |
| [03 — Registration Plates](Exercises/03-Registration-Plates/README.md) | Pattern recognition for Irish vehicle-registration strings | [`Plates.l`](Exercises/03-Registration-Plates/Plates.l) |
| [04 — Roman Numerals](Exercises/04-Roman-Numerals/README.md) | Roman numeral tokenisation and parsing | [`roman.l`](Exercises/04-Roman-Numerals/roman.l), [`roman.y`](Exercises/04-Roman-Numerals/roman.y) |
| [05 — Roman Calculator](Exercises/05-Roman-Calculator/README.md) | Arithmetic expression parsing using Roman numerals | [`romcalc.l`](Exercises/05-Roman-Calculator/romcalc.l), [`romcalc.y`](Exercises/05-Roman-Calculator/romcalc.y) |
| [06 — Calculator with Variables](Exercises/06-Calculator-With-Variables/README.md) | Expression evaluation, assignment and variable storage | [`calcwithvariables.l`](Exercises/06-Calculator-With-Variables/calcwithvariables.l), [`calcwithvariables.y`](Exercises/06-Calculator-With-Variables/calcwithvariables.y) |

## Exercise 01 - Even-Number Counter

The first exercise introduces lexical analysis through a Flex scanner that identifies integer tokens and counts values divisible by two.

### Implementation

The scanner uses a regular-expression rule to recognise sequences of decimal digits:

```lex
[0-9]+
```

When a number is recognised, its value is evaluated to determine whether it is even.

This exercise introduces:

- Regular-expression token recognition.
- Lexical actions written in C.
- Converting matched text into numerical values.
- Maintaining state across scanner matches.
- Producing output after processing input.

A successful submission is documented in the retained CodeMark evidence.

**Source:** [`even.l`](Exercises/01-Even-Numbers/even.l)

**Documentation:** [Exercise 01 — Even Numbers](Exercises/01-Even-Numbers/README.md)

## Exercise 02 - Lexical Filtering and Comments

The second exercise develops a Flex specification for recognising and processing selected character sequences.

The implementation distinguishes between different types of input, including comment-like patterns, quoted text and characters that trigger error messages.

### Concepts

- Matching lexical patterns using regular expressions.
- Consuming or suppressing recognised input.
- Handling quoted and unquoted sequences differently.
- Applying rule-ordering behaviour in Flex.
- Reporting lexical errors through scanner actions.

The exercise demonstrates how a lexer can selectively transform or reject input before later language-processing stages.

**Source:** [`comments.l`](Exercises/02-Comments/comments.l)

**Documentation:** [Exercise 02 — Comments](Exercises/02-Comments/README.md)

## Exercise 03 —-Irish Registration-Plate Lexer

The third exercise applies lexical analysis to a structured, real-world input format: Irish vehicle registration plates.

The program uses Flex regular expressions to identify registration strings and evaluate information encoded in their components.

### Implementation

The lexer defines patterns for:

- Registration-year prefixes.
- County identifiers.
- Serial-number components.
- Different registration-number formats.

When a matching registration is recognised, the scanner processes the year information and produces an age-related result or an invalid-input response.

This exercise demonstrates how lexical analysers can combine pattern recognition with application-specific validation rules.

The historical implementation uses 2024 as its reference year and is not intended as a current vehicle-registration validation service.

**Source:** [`Plates.l`](Exercises/03-Registration-Plates/Plates.l)

**Documentation:** [Exercise 03 — Registration Plates](Exercises/03-Registration-Plates/README.md)

## Exercise 04 - Roman Numeral Parser

The fourth exercise introduces the integration of **Flex and Bison** to recognise and evaluate Roman numeral expressions.

### Lexical Analysis

The Flex specification recognises Roman numeral symbols and selected subtractive combinations.

Examples include:

- Individual numeral symbols such as `I`, `V`, `X`, `L`, `C`, `D` and `M`.
- Subtractive combinations such as `IV`, `IX`, `XL`, `XC`, `CD` and `CM`.

Recognised tokens carry numerical information for processing by the parser.

### Syntax Analysis

The Bison grammar defines how sequences of recognised tokens can be reduced into numerical values.

Semantic actions associated with grammar productions determine the result of each recognised expression.

This exercise introduces the relationship between a lexical analyser and a parser:

1. Flex recognises the input tokens.
2. The lexer supplies tokens and associated values.
3. Bison applies grammar productions.
4. Semantic actions calculate results.

**Sources:** [`roman.l`](Exercises/04-Roman-Numerals/roman.l) · [`roman.y`](Exercises/04-Roman-Numerals/roman.y)

**Documentation:** [Exercise 04 — Roman Numerals](Exercises/04-Roman-Numerals/README.md)

## Exercise 05 - Roman Numeral Calculator

The fifth exercise extends Roman numeral recognition into arithmetic expression evaluation.

Rather than processing isolated numerals, the program combines a lexer and parser to interpret mathematical expressions written using Roman numeral operands.

### Features

- Roman numeral recognition.
- Arithmetic operators.
- Addition and subtraction.
- Multiplication and division.
- Unary negation.
- Grouping and expression structure.
- Conversion of numerical results into Roman numeral output.

### Architecture

The Flex specification identifies numeral tokens, operators and other relevant input symbols.

The Bison grammar describes the permitted structure of arithmetic expressions and associates semantic actions with the grammar productions.

A conversion routine translates calculated integer values into Roman numeral representations.

The exercise demonstrates how lexical processing, grammatical structure and expression evaluation work together in a language-processing pipeline.

**Sources:** [`romcalc.l`](Exercises/05-Roman-Calculator/romcalc.l) · [`romcalc.y`](Exercises/05-Roman-Calculator/romcalc.y)

**Documentation:** [Exercise 05 — Roman Calculator](Exercises/05-Roman-Calculator/README.md)

## Exercise 06 - Calculator with Variables

The sixth exercise introduces a small expression language supporting arithmetic operations and variables.

It extends the preceding calculator work by allowing expressions to interact with stored values.

### Language Features

The lexer and parser recognise:

- Numeric literals.
- Single-letter variable identifiers.
- Arithmetic operators.
- Assignment statements.
- Expression evaluation.
- Statement delimiters.
- Output operations.

### Variable Storage

The parser uses a variable table to store values assigned to identifiers.

Expressions can subsequently reference those identifiers, allowing calculations to depend on previously stored values.

### Grammar Design

The implementation separates different levels of arithmetic expressions to represent operator precedence.

This exercise combines several fundamental compiler concepts:

- Lexical token recognition.
- Context-free grammar design.
- Syntax-directed evaluation.
- Variable assignment and lookup.
- Simple symbol-table storage.

**Sources:** [`calcwithvariables.l`](Exercises/06-Calculator-With-Variables/calcwithvariables.l) · [`calcwithvariables.y`](Exercises/06-Calculator-With-Variables/calcwithvariables.y)

**Documentation:** [Exercise 06 — Calculator with Variables](Exercises/06-Calculator-With-Variables/README.md)

## Exam Practice

The repository also includes a separate Flex/Bison grammar exercise.

The exercise explores a small arithmetic language supporting:

- Integer literals.
- Arithmetic operators.
- Square-bracket grouping.
- Unary minus.
- Newline-delimited expression evaluation.

The lexer and parser sources are preserved separately from the practical exercises to distinguish exam preparation from coursework submissions.

**Sources:** [`ex2.l`](Exam-Practice/ex2.l) · [`ex2.y`](Exam-Practice/ex2.y)

**Documentation:** [Exam Practice](Exam-Practice/README.md)

## Submission Evidence

Two screenshots from the original CodeMark environment have been retained.

### Even-Number Lexer

![CodeMark results for even-number lexer](Evidence/even-codemark-results.png)

*CodeMark screenshot showing successful compilation and three passing test cases for the even-number exercise.*

### Registration-Plate Lexer

![CodeMark results for registration-plate exercise](Evidence/registration-plates-codemark-results.png)

*CodeMark screenshot indicating a 100% result for the displayed registration-plate submission attempt.*

These screenshots document results for specific exercises and should not be interpreted as evidence of an overall module grade.

**[View all submission evidence](Evidence/README.md)**

## Building the Coursework

### Requirements

The practical implementations use tools such as:

- Flex
- GNU Bison
- A C compiler
- A compatible Flex runtime library

### Flex-Only Exercises

For a standalone lexer, the general process is to generate C source using Flex and then compile it.

For example:

```bash
flex -o lex.yy.c comments.l
cc lex.yy.c -o comments -lfl
```

### Flex and Bison Exercises

A combined lexer/parser implementation requires both source-processing stages.

For the Roman numeral parser, the intended workflow is:

```bash
bison -d -o roman.tab.c roman.y
flex -o lex.yy.c roman.l
cc roman.tab.c lex.yy.c -o roman -lfl
```

Bison generates the parser and token definitions, Flex generates the lexer, and the C compiler links their generated output.

These commands illustrate the expected toolchain rather than certify that every retained exercise compiles or executes unmodified.

## Academic Context

**University:** Trinity College Dublin  
**Degree:** Computer Science  
**Module:** CSU33071 – Compiler Design I  
**Academic Year:** 2023–2024  
**Year:** 3

The practical exercises formed part of the study of lexical analysis, syntax analysis and language-processing tools.

## Archive Note

This repository forms part of a personal academic archive documenting Computer Science coursework completed at Trinity College Dublin.

The original Flex and Bison sources have been retained alongside retrospective technical documentation explaining their purpose, implementation and underlying concepts.

Source files are organised separately from exam-practice material and retained CodeMark evidence.

Generated lexer/parser C files, compiled executables, lecture notes and examination solutions have been excluded to keep the repository focused on relevant programming work.

The retained CodeMark screenshots document particular exercise attempts rather than the overall module assessment.

The Roman numeral calculator source also retains its original acknowledgement of a third-party conversion reference. Additional information about preservation decisions and attribution is available in the [source provenance notes](Exercises/PROVENANCE.md).
