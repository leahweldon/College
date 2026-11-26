<sub>[← Year 3](../README.md) · [All years](../../../README.md)</sub>

# CSU33014 · Concurrent Systems I

**Trinity College Dublin · Year 3 · 2023–24**  
**C · SSE intrinsics · OpenMP · SIMD · performance optimisation**

Programming work for **CSU33014 Concurrent Systems I**, focusing on concurrent and high-performance computation, modern processor architectures, SIMD vectorisation, thread-level parallelism and the memory-performance considerations that shape efficient programs.

It covers a series of **x86 SIMD practical exercises**, **2024 exam practice**, and a **collaborative parallel convolution project** that has its own repository.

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
| **[2024 Exam Practice](Exam-Practice/README.md)** | Annual Question 1 C/SSE solution and test harness |
| **[Provenance](PROVENANCE.md)** | Authorship, course-provided code and what is included |

## Featured project: Parallel Multi-Kernel Convolution

For Lab 2, **Faith Olopade, Darius Pop and Leah Weldon** developed a C implementation of multichannel, multikernel convolution using **OpenMP** for kernel-level parallelism and **SSE intrinsics** for inner-loop vector operations. The group report records speedups of up to **98.27×** over the supplied scalar reference.

**[Explore the standalone project repository](https://github.com/leahweldon/Parallel-Multi-Kernel-Convolution)**, including its source, benchmark measurements, report, build recipe and validation script.

## Build environment

The source uses **x86-specific SSE intrinsics** and GNU C tools. Lab and exam targets can be built with `make` inside their respective directories. The standalone convolution repository documents its own OpenMP/GCC build and checking workflow.

## Academic context

The collaborative project credits all contributors and identifies the original course-provided harness separately. See [PROVENANCE.md](PROVENANCE.md) for details.

---

<sub>[← Back to Year 3](../README.md) · [All years](../../../README.md)</sub>
