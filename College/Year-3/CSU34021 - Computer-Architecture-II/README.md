
# CSU34021 – Computer Architecture II

Coursework completed for **CSU34021 – Computer Architecture II** during Year 3 of Computer Science at **Trinity College Dublin**.

## Overview

This module developed a deeper understanding of computer architecture, focusing on processor instruction sets, low-level programming, execution efficiency, memory organisation and the relationship between software instructions and hardware behaviour.

The coursework explored assembly programming across different processor architectures, including recursive procedures, stack management, register usage and integer representation. It also examined instruction-level optimisation, RISC processor design, register-window management, pipelined execution and virtual memory.

Practical exercises combined assembly and C programming with architectural analysis, requiring an understanding of how instructions are executed, how procedure calls interact with processor resources, and how architectural design decisions affect execution and performance.

The repository preserves three original coursework tutorials, including assembly implementations, C source code, register-bank and stack diagrams, recorded execution results, and written solutions to processor pipelining and memory-management problems.

## Topics Covered

- Computer organisation and processor architecture
- Instruction set architectures (ISAs) and instruction execution
- CISC and RISC architectural concepts
- IA-32 and x86-64 assembly programming
- Processor registers, register allocation and data representation
- Procedure calls, recursion and stack-frame management
- Parameter passing, return values and calling conventions
- Integer-to-string conversion using arithmetic instructions
- RISC instruction scheduling and code optimisation
- Branch instructions, delay slots and control-flow optimisation
- Register windows, register-bank management and recursive execution
- Register overflow and underflow conditions
- MIPS/DLX instruction pipelines and execution stages
- Data dependencies, pipeline hazards, stalls and forwarding
- Instruction-level parallelism and out-of-order execution
- Memory hierarchy and virtual memory management
- Address translation, paging and multilevel page tables
- Processor performance and execution-cycle analysis

## Technology

- **Programming Languages:** C, x86/x86-64 assembly and RISC-style assembly
- **Assembly Environment:** MASM32-oriented assembly and architecture-specific instruction examples
- **Architectures Studied:** IA-32, x86-64, RISC and MIPS/DLX
- **Documentation:** PDF reports, Word documents, stack diagrams and execution screenshots
- **Techniques:** Assembly programming, recursive procedure implementation, instruction optimisation, register-window analysis, pipeline scheduling and virtual-memory calculations

## Repository Contents

### Tutorial 1 - Assembly Programming and Stack Management

Tutorial 1 focuses on low-level programming using assembly language, exploring procedure calls, recursion, stack-frame organisation and integer representation.

The coursework contains two assembly programming exercises.

| Task | Source and evidence | Focus |
|---|---|---|
| **Task 1 – Recursive Assembly Procedure** | [`Assignment1.1.asm`](Tutorials/Tutorial-01/Assignment1.1.asm) | Recursive summation using assembly procedures, stack frames, parameter passing and register preservation |
| **Task 2 – Integer-to-String Conversion** | [`Assignment1.2.asm`](Tutorials/Tutorial-01/Assignment1.2.asm) | Converting a 64-bit integer into decimal characters through division, remainder extraction and low-level output operations |

#### Task 1 - Recursive Assembly Procedure

The first exercise implements an assembly routine, `my_sum3`, which recursively processes three integer parameters.

The implementation demonstrates:

- Establishing and restoring stack frames using the base and stack pointers.
- Accessing procedure arguments through stack-relative addressing.
- Preserving registers across procedure calls.
- Managing local variables and recursive arguments on the stack.
- Applying conditional branches to control recursion and arithmetic operations.
- Returning calculated results through processor registers.
- Using a wrapper procedure to prepare arguments and invoke the recursive routine.

The accompanying evidence documents contain original execution screenshots and stack diagrams illustrating the behaviour of the assembly program.

#### Task 2 - Integer-to-String Conversion

The second exercise explores the conversion of an integer into a sequence of printable decimal characters using x86-64-oriented assembly instructions.

The implementation examines:

- Division and remainder operations for extracting decimal digits.
- Conversion of numerical digits into ASCII characters.
- Buffer allocation and character storage.
- Register usage during arithmetic and memory operations.
- System-call-based output and low-level program control.

The exercise illustrates how operations commonly provided by high-level language libraries can be expressed through lower-level instructions and explicit register manipulation.

**Supporting evidence:**

- [`Task 1 – Screenshots and Stack Diagram`](Tutorials/Tutorial-01/Evidence/Task-1-Screenshots-and-Stack-Diagram.docx)
- [`Task 2 – Screenshots and Stack Diagram`](Tutorials/Tutorial-01/Evidence/Task-2-Screenshots-and-Stack-Diagram.docx)

### Tutorial 2 - RISC Optimisation and Register Windows

Tutorial 2 investigates instruction scheduling, RISC-style assembly optimisation and the management of processor registers during recursive computation.

The coursework consists of two programming questions supported by a register-bank explanation and recorded execution results.

| Question | Source and evidence | Focus |
|---|---|---|
| **Question 1 – RISC Assembly Optimisation** | [`Question 1.txt`](Tutorials/Tutorial-02/Question%201.txt) | Comparing unoptimised and optimised RISC-style instruction sequences, including branch delay slots and procedure calls |
| **Question 2 – Register-Window Analysis** | [`Question 2.c`](Tutorials/Tutorial-02/Question%202.c) | Recursive three-parameter Ackermann function with register availability, overflow and underflow accounting |

#### Question 1 - RISC Assembly Optimisation

The first exercise presents unoptimised and optimised versions of RISC-style assembly routines for determining the minimum of several integer values.

The implementation includes `min3` and `min5` procedures alongside a main routine that prepares arguments, invokes the procedures and processes their results.

The exercise explores:

- RISC instruction structure and register-based operations.
- Procedure calls and register-based parameter passing.
- Conditional branches and control-flow dependencies.
- Branch and procedure-call delay slots.
- Replacing unnecessary no-operation instructions with useful work.
- Instruction scheduling to reduce avoidable execution overhead.
- Comparing alternative instruction sequences for the same intended computation.

The two versions demonstrate the principles of instruction-level optimisation and the importance of understanding architectural execution constraints when reorganising assembly code.

#### Question 2 - Recursive Computation and Register Windows

The second exercise implements a recursive three-parameter Ackermann function in C and models register-window availability during nested function calls.

The program records:

- The total number of recursive function calls.
- The number of register overflow events.
- The number of register underflow events.
- The current simulated register usage during execution.
- The final result of the recursive computation.

The implementation uses explicit counters and helper functions to model the effects of recursive calls on a limited register resource.

The accompanying diagrams and screenshots document the coursework's register-bank analysis and experimental outputs.

**Supporting evidence:**

- [`Register Bank Explanation.pdf`](Tutorials/Tutorial-02/Register%20Bank%20Explanation.pdf)
- [`Sequence 01 – m=2, n=3, p=3`](Tutorials/Tutorial-02/Sequence-01-m2-n3-p3.png)
- [`Sequence 02 – m=1, n=8, p=8`](Tutorials/Tutorial-02/Sequence-02-m1-n8-p8.png)
- [`Sequence 03 – m=10, n=5, p=2`](Tutorials/Tutorial-02/Sequence-03-m10-n5-p2.png)

### Tutorial 3 - Instruction Pipelining and Memory Management

Tutorial 3 consists of a written assignment investigating processor instruction execution, pipelining and virtual memory.

The eight-page submission contains worked problems, pipeline diagrams and supporting calculations.

| Area | Files | Focus |
|---|---|---|
| **MIPS/DLX Pipeline Analysis** | [`Tutorial-03-Worked-Assignment.pdf`](Tutorials/Tutorial-03/Tutorial-03-Worked-Assignment.pdf) | Instruction scheduling, data dependencies, pipeline stages, forwarding, execution cycles and register-state analysis |
| **Memory Management** | [Worked Assignment](Tutorials/Tutorial-03/Tutorial-03-Worked-Assignment.pdf) | Virtual-memory organisation, address translation and multilevel page-table calculations |

#### Instruction Pipelining

The first part investigates the execution of MIPS-style instructions within a processor pipeline.

The analysis considers the five conventional pipeline stages:

1. **Instruction Fetch (IF):** Retrieving instructions from memory.
2. **Instruction Decode (ID):** Decoding instructions and accessing register operands.
3. **Execute (EX):** Performing arithmetic, logic and address calculations.
4. **Memory Access (MEM):** Reading from or writing to memory where required.
5. **Write Back (WB):** Updating the destination register.

The worked questions examine instruction dependencies, execution ordering, pipeline timing and the effects of hazards on the completion of instruction sequences.

The coursework also considers forwarding and out-of-order execution in relation to instruction scheduling and processor performance.

#### Memory Management

The second part examines virtual-memory concepts and the translation of addresses through hierarchical page-table structures.

The written exercises involve:

- Virtual and physical address spaces.
- Memory addressing and page organisation.
- Multilevel page-table structures.
- Address-bit allocation and page-table indexing.
- Calculations relating to memory requirements and address translation.

Together, these exercises connect instruction-level processor behaviour with the broader architectural mechanisms used to manage memory.

## Academic Context

**University:** Trinity College Dublin  
**Course:** Computer Science  
**Module:** CSU34021 – Computer Architecture II  
**Academic Year:** 2023–2024  
**Year:** 3

## Archive Note

The coursework is preserved as a historical record of the original assignments undertaken during the 2023–2024 academic year.

The assembly and C implementations retain their original coursework structure. Supporting screenshots, stack diagrams and register-bank explanations are included where available. The Tutorial 3 written assignment is retained in a redacted form to remove personal identifiers.

The assembly examples reflect their original architectural and coursework contexts and may require platform-specific tooling or adaptation for execution. 

---

> This repository is maintained as a personal academic archive. The coursework reflects the concepts studied, implementations developed and architectural analyses undertaken during the module.
