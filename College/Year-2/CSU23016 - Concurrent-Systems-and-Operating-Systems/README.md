
# CSU23016 – Concurrent Systems and Operating Systems

Coursework completed for **CSU23016 – Concurrent Systems and Operating Systems** during Year 2 of Computer Science at **Trinity College Dublin**.

## Overview

This module explored the principles underlying operating systems and concurrent computation, focusing on how multiple threads and processes execute, communicate and coordinate access to shared resources.

The practical work introduced concurrent programming using POSIX threads in C, thread synchronisation mechanisms and formal modelling using Promela and SPIN.

Through three practical exercises, the coursework demonstrates the challenges of nondeterministic execution, the need for correct synchronisation and the use of model checking to reason about concurrent system behaviour.

## Topics Covered

- Operating systems and concurrent execution
- Processes and threads
- POSIX threads (`pthreads`)
- Thread creation and execution
- Shared memory and race conditions
- Scheduling and nondeterminism
- Critical sections and mutual exclusion
- Synchronisation using mutexes
- Condition variables and thread coordination
- Producer-consumer communication
- Readers-writers synchronisation
- Deadlock and concurrency correctness
- Formal modelling of concurrent systems
- Promela modelling language
- SPIN model checking
- State-space exploration and verification

## Technology

- **Language:** C
- **Concurrency:** POSIX Threads (`pthread`)
- **Formal Modelling:** Promela
- **Model Checking:** SPIN
- **Compilation:** GCC
- **Environment:** Unix-like command-line environment
- **Concepts:** Multithreading, shared-memory synchronisation, nondeterministic execution and concurrent system verification

## Repository Contents

### Practical Exercises

The repository contains three practical exercises covering multithreaded programming, synchronisation and formal modelling.

| Practical | Files | Focus |
|---|---|---|
| **1 – POSIX Threads** | [`sumofhellos.c`](Practicals/Practical-01/sumofhellos.c) · [`p1.log`](Practicals/Practical-01/p1.log) | Creating threads and observing nondeterministic updates to shared state |
| **2 – Thread Synchronisation** | [`practical2.c`](Practicals/Practical-02/practical2.c) · [`cond.c`](Practicals/Practical-02/cond.c) · [`1to10.txt`](Practicals/Practical-02/1to10.txt) · [`1to20.txt`](Practicals/Practical-02/1to20.txt) | Coordinating concurrent execution using synchronisation mechanisms |
| **3 – Formal Model Checking** | [`pthreads.pml`](Practicals/Practical-03/pthreads.pml) · [`writer-and-readers.pml`](Practicals/Practical-03/writer-and-readers.pml) | Modelling and analysing concurrent behaviour using Promela and SPIN |

### Practical 1 – POSIX Threads and Race Conditions

Practical 1 introduces multithreaded execution using POSIX threads in C.

The program creates multiple threads that operate on shared state, demonstrating how the order and timing of concurrent operations can influence the final result.

Key concepts include:

- Creating and executing threads with the POSIX threads API.
- Sharing variables between concurrently executing threads.
- Observing nondeterministic execution.
- Understanding how unsynchronised access can produce race conditions.
- Examining recorded program output to identify differences between executions.

The archived execution log provides an example of the behaviour observed during the practical.

**Files:**

- [`sumofhellos.c`](Practicals/Practical-01/sumofhellos.c) — C source code for the multithreaded program.
- [`p1.log`](Practicals/Practical-01/p1.log) — Recorded execution output.

### Practical 2 – Thread Synchronisation

Practical 2 explores synchronisation and coordination between concurrently executing threads.

The exercise uses C and POSIX threads to investigate the mechanisms needed to control access to shared resources and coordinate activity between threads.

Key concepts include:

- Shared-memory communication between threads.
- Synchronisation using POSIX threading primitives.
- Mutexes and condition variables.
- Coordination between concurrent operations.
- Producer-consumer-style execution.
- Testing concurrent programs using supplied input data.

The practical includes two text datasets that can be used to exercise the program with different input sequences.

**Files:**

- [`practical2.c`](Practicals/Practical-02/practical2.c) — Main concurrent programming exercise.
- [`cond.c`](Practicals/Practical-02/cond.c) — Supporting condition-variable example.
- [`1to10.txt`](Practicals/Practical-02/1to10.txt) — Input dataset containing values from 1 to 10.
- [`1to20.txt`](Practicals/Practical-02/1to20.txt) — Input dataset containing values from 1 to 20.

### Practical 3 – Concurrent System Modelling with SPIN

Practical 3 introduces formal modelling and verification of concurrent systems using Promela and the SPIN model checker.

The exercise examines how concurrent operations can be represented as interacting processes and how their possible execution sequences can be explored systematically.

Key concepts include:

- Representing concurrent processes using Promela.
- Modelling interactions and synchronisation between processes.
- Exploring possible execution interleavings.
- Investigating readers-writers synchronisation.
- Reasoning about concurrent behaviour beyond individual program executions.
- Using model checking to investigate correctness properties.

Unlike conventional testing, which observes selected executions, model checking can systematically explore reachable states within the bounds of a model.

**Files:**

- [`pthreads.pml`](Practicals/Practical-03/pthreads.pml) — Promela model associated with the threading exercises.
- [`writer-and-readers.pml`](Practicals/Practical-03/writer-and-readers.pml) — Promela model exploring reader-writer concurrency.

## Running the Practical Exercises

The C practicals require a compiler with POSIX threads support. The Promela models require SPIN.

### Practical 1

From the `Practicals/Practical-01` directory:

```bash
gcc -Wall -pthread sumofhellos.c -o sumofhellos
./sumofhellos
```

Because the program demonstrates concurrent execution, results may differ between runs.

### Practical 2

From the `Practicals/Practical-02` directory:

```bash
gcc -Wall -pthread practical2.c -o practical2
```

The included `1to10.txt` and `1to20.txt` files provide input data for the practical. Run the program with the input method supported by its implementation.

The accompanying `cond.c` file can be compiled separately:

```bash
gcc -Wall -pthread cond.c -o cond
```

### Practical 3

Install SPIN and navigate to `Practicals/Practical-03`.

To perform an initial simulation of a Promela model:

```bash
spin pthreads.pml
spin writer-and-readers.pml
```

Further verification may be performed with SPIN's verification workflow, depending on the properties being investigated.

## Academic Context

**University:** Trinity College Dublin  
**Course:** Computer Science  
**Module:** CSU23016 – Concurrent Systems and Operating Systems  
**Academic Year:** 2022–2023  
**Year:** 2

## Archive Note

This repository preserves the recovered source code, input datasets and execution evidence associated with the three practical exercises.

Generated binaries, intermediate SPIN verification files and duplicate source archives have been excluded to keep the repository focused on readable, reproducible source material.

---

> This repository is maintained as a personal academic archive. The coursework reflects the concepts studied and practical techniques explored during the module.
