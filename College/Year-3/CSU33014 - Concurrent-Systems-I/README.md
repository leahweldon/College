# CSU33014 - Concurrent Systems I

**Trinity College Dublin · Year 3 Computer Science · 2023–2024**

An archive of original programming work from **CSU33014 - Concurrent Systems I**, focusing on concurrent and high-performance computation, modern processor architectures, SIMD vectorisation, thread-level parallelism and the memory-performance considerations that shape efficient programs.

The repository documents a series of **x86 SIMD practical exercises**, retained **2024 exam practice**, and a **collaborative parallel convolution project** maintained separately as a standalone technical portfolio project.

## Technical themes

- SIMD programming and vector intrinsics (SSE)
- Parallel computation and thread-level concurrency
- OpenMP parallelisation of independent work
- Compiler-assisted optimisation and loop transformations
- Data locality, caches and effective memory access
- High-performance numerical computing in C
- Correctness checking against scalar reference implementations
- Benchmark interpretation and hardware-dependent performance

The taught syllabus also covered processor architectures, instruction-level parallelism, multiprocessors, MPI and GPU programming.

## Contents

| Section | Description |
|---|---|
| **[Lab 1 — Vector Programming with SSE](Lab-1/README.md)** | Six vectorisation exercises plus a worked introductory routine, original C harness and Makefile |
| **[Lab 2 — Parallel Multi-Kernel Convolution](Lab-2/README.md)** | Team project using OpenMP, SIMD and kernel repacking; documented in a separate repository |
| **[2024 Exam Practice](Exam-Practice/README.md)** | Retained Annual Question 1 C/SSE solution and test harness |
| **[Archive Notes](PROVENANCE.md)** | File curation, excluded duplicates, provenance and verification limits |

## Spotlight project - Parallel Multi-Kernel Convolution

For Lab 2, **Faith Olopade, Darius Pop and Leah Weldon** developed a C implementation of multichannel, multikernel convolution using **OpenMP** for kernel-level parallelism and **SSE intrinsics** for inner-loop vector operations. The original group report records speedups of up to **98.27×** relative to the supplied scalar reference in its historical test configurations.

**[Explore the standalone project repository](https://github.com/leahweldon/Parallel-Multi-Kernel-Convolution)**, including its source, archived benchmark measurements, report, build recipe and validation script. These are historical project results.

## Build environment

The source uses **x86-specific SSE intrinsics** and GNU C tools. Lab and exam targets can be built with `make` inside their respective directories. The standalone convolution repository documents its own OpenMP/GCC build and checking workflow.

## Academic context and scope

This module formed part of the third year of the Computer Science degree at Trinity College Dublin. Original coursework sources are retained as historical work, with supplementary documentation explaining the programs and their technical context.

The collaborative project credits all contributors and identifies the original course-provided harness separately. See [PROVENANCE.md](PROVENANCE.md) for archive decisions and verification limitations.
