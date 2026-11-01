
# CSU34016 – Introduction to Functional Programming

Coursework completed for **CSU34016 – Introduction to Functional Programming** during Year 3 of Computer Science at **Trinity College Dublin**.

## Overview

This module introduced functional programming as a declarative approach to software development, focusing on the mathematical foundations of computation, function composition, immutable data, recursion and higher-order abstractions.

The coursework was developed using **Haskell**, progressing from introductory functions and list processing to algebraic data types, expression evaluation, monadic computation and formal reasoning about program behaviour.

Five programming exercises explored increasingly sophisticated functional programming concepts, including list comprehensions, recursive processing, accumulator-based operations, `Maybe`-based error handling, higher-order functions, polymorphic monadic evaluation and file input/output.

The final exercise introduced formal verification through equational reasoning, mathematical induction, reduction and case analysis using the course's theory and proof-checking framework.

This repository preserves the original Haskell coursework implementations, formal proof scripts and a recovered tutorial exercise. The material is organised by exercise, with supporting input/output examples and documentation retained where available.

## Topics Covered

- Functional programming principles and declarative computation
- Pure functions, immutability and referential transparency
- Haskell syntax, expressions and type signatures
- Pattern matching and guarded expressions
- Recursive function definitions
- Lists, tuples and list comprehensions
- Filtering, mapping and folding
- Higher-order functions and function composition
- Partial application and curried functions
- Algebraic data types and recursive expression structures
- Pattern matching over algebraic data types
- Environment-based expression evaluation
- Optional values and error handling using `Maybe`
- Functors and monadic computation
- Polymorphism and type classes
- The `MonadFail` abstraction
- Tail-recursive accumulation and fold-based computation
- Function application over collections of values
- File input/output and the `IO` monad
- Equational reasoning and program properties
- Formal proof strategies and algebraic rewriting
- Mathematical induction over recursive structures
- Reduction, case analysis and proof construction

## Technology

- **Programming Language:** Haskell
- **Source Files:** Haskell modules (`.hs`)
- **Formal Reasoning:** Course-specific theory and proof scripts (`.thr`)
- **Proof Framework:** Course-provided proof-checking environment
- **Input/Output:** Haskell `IO`, file reading and writing
- **Techniques:** Recursion, pattern matching, higher-order functions, algebraic data types, monadic evaluation, folds and equational reasoning

## Repository Contents

### Programming Exercises

The repository contains five coursework exercises, reflecting a progression from introductory functional programming to more advanced abstractions and formal reasoning.

| Exercise | Source and documentation | Focus |
|---|---|---|
| **01 – Introduction to Haskell** | [`Ex1.hs`](Exercises/Exercise-01/Ex1.hs) | Basic function definitions, integer arithmetic and type signatures |
| **02 – List Processing and Opcode Interpretation** | [`Ex2.hs`](Exercises/Exercise-02/Ex2.hs) | List comprehensions, filtering, folds, `Maybe` values and custom opcode processing |
| **03 – Expression Evaluation** | [`Ex3.hs`](Exercises/Exercise-03/Ex3.hs) | Algebraic data types, recursive expression trees, evaluation, error handling and simplification |
| **04 – Monads and Higher-Order Functions** | [`Exercise-04/`](Exercises/Exercise-04/) | Monadic expression evaluation, fold abstractions, numeric transformations and file processing |
| **05 – Formal Proofs and Equational Reasoning** | [`Exercise-05/`](Exercises/Exercise-05/) | Equational proofs, reduction, induction and case analysis using a course-specific proof language |

### Exercise 01 – Introduction to Haskell

The first exercise introduces the fundamentals of writing functions in Haskell.

The implementation defines a typed function performing an integer arithmetic operation according to an individually generated exercise specification.

The exercise demonstrates:

- Haskell module declarations.
- Function definitions and type signatures.
- Integer arithmetic.
- Applying a function to an input value.
- Expressing a computational operation as a pure function.

**Source:** [`Ex1.hs`](Exercises/Exercise-01/Ex1.hs)

### Exercise 02 – List Processing and Opcode Interpretation

The second exercise explores list processing, higher-order operations and the interpretation of custom instructions encoded as values.

The first three questions use list comprehensions and folds to select elements from lists and perform arithmetic operations on the selected values.

The remaining questions introduce an interpreter for custom operation codes represented within lists of `Maybe Int` values.

The implementation investigates:

- Selecting elements at specified positions in a list.
- Applying arithmetic operations to selected elements.
- Combining values using folds.
- Representing potentially absent data using `Maybe`.
- Defining custom algebraic data types for operation modes.
- Decoding numerical operation codes.
- Processing fixed-length and sentinel-terminated operand sequences.
- Handling absent operands through termination, skipping or replacement values.
- Carrying forward remaining input for subsequent processing.

The exercise demonstrates how pattern matching, recursive processing and higher-order operations can be combined to express structured computations over lists.

**Source:** [`Ex2.hs`](Exercises/Exercise-02/Ex2.hs)

### Exercise 03 – Expression Evaluation

The third exercise develops evaluators for a small expression language represented using an algebraic data type.

The `GExpr` type models numerical values, variable names, arithmetic expressions and Boolean-style operations.

An environment represented as a dictionary associates variable identifiers with floating-point values.

The coursework implements three principal functions:

| Function | Purpose |
|---|---|
| `eval` | Recursively evaluates expressions and may produce runtime errors for invalid operations |
| `meval` | Evaluates expressions using `Maybe Float` to represent successful or unsuccessful computation |
| `simp` | Applies selected algebraic simplification rules to expression structures |

The implementation explores:

- Constructing recursive algebraic data types.
- Representing expressions as tree structures.
- Recursive interpretation through pattern matching.
- Looking up variables in an evaluation environment.
- Performing arithmetic and logical operations.
- Handling undefined variables and division by zero.
- Propagating failure using the `Maybe` type.
- Simplifying expressions through algebraic identities.
- Preparing example expressions and expected results for evaluation.

This exercise connects functional programming with concepts used in interpreters, compilers and symbolic computation.

**Source:** [`Ex3.hs`](Exercises/Exercise-03/Ex3.hs)

### Exercise 04 – Monads and Higher-Order Functions

The fourth exercise extends the preceding expression-evaluation work and investigates abstractions for computations, recursion and file processing.

#### Monadic Expression Evaluation

The first question generalises expression evaluation using a polymorphic function constrained by `MonadFail`.

The implementation explores how monadic operations can sequence dependent computations and propagate failures.

Concepts include:

- Monadic computation and `do` notation.
- Monadic binding and returning values.
- The `MonadFail` type-class constraint.
- Error propagation through a computational context.
- Applying `fmap` to transform results without removing their context.
- Reusing expression-evaluation logic across compatible monadic types.

#### Higher-Order Function Abstraction

The second question examines several recursive functions that share a common accumulation pattern.

The exercise uses a higher-order fold to express operations such as list length, summation, multiplication and concatenation through an abstract combining function and initial accumulator.

This demonstrates how higher-order functions capture reusable patterns that would otherwise require separate recursive implementations.

#### Numeric Processing and File I/O

The third question applies a sequence of arithmetic functions to values read from an input file.

The program:

1. Reads numerical values from `input.dat`.
2. Applies a repeating sequence of arithmetic operations.
3. Writes the transformed values to `output.dat`.
4. Displays the processed values in the console.

This exercise introduces practical file handling while retaining the functional approach to transforming data.

#### Exercise Files

| Resource | File | Description |
|---|---|---|
| Exercise Implementation | [`Ex4.hs`](Exercises/Exercise-04/Ex4.hs) | Monadic evaluation, higher-order folds, arithmetic transformations and original test functions |
| Main Program | [`Main.hs`](Exercises/Exercise-04/Main.hs) | File-based processing using `IO` and function application |
| Input Data | [`input.dat`](Exercises/Exercise-04/input.dat) | Numerical input used by the program |
| Recorded Output | [`output.dat`](Exercises/Exercise-04/output.dat) | Preserved numerical output from the coursework |

### Exercise 05 – Formal Proofs and Equational Reasoning

The fifth exercise introduces formal reasoning about functional programs using a course-specific proof language.

Rather than implementing a conventional application, the exercise develops proof scripts intended to establish properties of arithmetic expressions, recursive functions and list-processing operations.

The coursework examines several proof techniques:

- **Equational reasoning:** Transforming expressions through valid algebraic laws.
- **Reduction:** Simplifying expressions using definitions and known identities.
- **Structural induction:** Reasoning about recursively defined list operations.
- **Case analysis:** Dividing a theorem into cases according to conditions on its inputs.
- **Function unfolding:** Expanding recursive and guarded function definitions.
- **Proof strategies:** Organising sequences of transformations using the course's proof language.

The archived Haskell definitions provide the functions referenced by the associated theory scripts.

#### Proof Files

| Resource | File | Focus |
|---|---|---|
| Question 1 | [`Ex5Q1.thr`](Exercises/Exercise-05/Ex5Q1.thr) | Arithmetic identities and equational rewriting |
| Question 2 | [`Ex5Q2.thr`](Exercises/Exercise-05/Ex5Q2.thr) | Reduction of a recursively defined numerical function |
| Question 3 | [`Ex5Q3.thr`](Exercises/Exercise-05/Ex5Q3.thr) | Inductive reasoning about a recursive list function |
| Question 4 | [`Ex5Q4.thr`](Exercises/Exercise-05/Ex5Q4.thr) | Case analysis involving a guarded numerical function |
| Haskell Definitions | [`Ex5.hs`](Exercises/Exercise-05/Ex5.hs) | Function definitions referenced by the proof scripts |
| Exercise Documentation | [`README.md`](Exercises/Exercise-05/README.md) | Explanation of proof files, provenance and external dependencies |

The proof scripts reference externally provided theory libraries and the module's proof-checking environment.

### Tutorial Exercises

#### Tutorial 02 – List Concatenation

The retained tutorial explores how list concatenation can be structured recursively using different evaluation associations.

Two functions are implemented:

- **`lcat`:** Constructs a left-associated sequence of concatenation operations.
- **`rcat`:** Constructs a right-associated sequence of concatenation operations.

The exercise provides a practical introduction to recursive list processing and the importance of how repeated list operations are grouped.

| Resource | File | Description |
|---|---|---|
| Tutorial Solution | [`Tut2.hs`](Tutorials/Tutorial-02/Tut2.hs) | Recovered Haskell implementations of left- and right-associated concatenation |
| Tutorial Documentation | [`README.md`](Tutorials/Tutorial-02/README.md) | Explanation of the exercise and its archival provenance |

## Academic Context

**University:** Trinity College Dublin  
**Course:** Computer Science  
**Module:** CSU34016 – Introduction to Functional Programming  
**Academic Year:** 2023–2024  
**Year:** 3  
**Semester:** 1

## Archive Note

The course-provided exercise generator, proof-checking implementation, reference theory libraries, lecturer solutions and generated build artifacts are excluded.

---

> This repository is maintained as a personal academic archive. The coursework reflects the functional programming concepts studied, Haskell implementations developed and formal reasoning techniques explored during the module.
