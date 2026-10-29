
# CSU23021 – Microprocessor Systems

Coursework completed for **CSU23021 – Microprocessor Systems** during Year 2 of Computer Science at **Trinity College Dublin**.

## Overview

This module explored the architecture, programming and operation of microprocessor-based systems, combining high-level programming in C with low-level ARM assembly and direct interaction with embedded hardware.

The practical work was developed around the **Raspberry Pi Pico**, powered by the RP2040 microcontroller, and introduced the relationship between software execution, processor architecture, memory organisation and hardware peripherals.

Through ten laboratory exercises and two programming assignments, the coursework examined embedded application development, GPIO control, ARM assembly programming, debugging, multicore execution, cache performance, peripheral interfaces and hardware-level input/output.

The module culminated in the development of an interactive **Morse Code Learning Game**, created collaboratively using C and ARM assembly for the MAKER-PI-PICO development board.

This repository preserves the laboratory source code, assembly implementations, build configurations, recorded experimental results and assignment files. The collaborative Morse Code project is also maintained as a standalone repository, preserving its original Git history and team contributions.

## Topics Covered

- Microprocessor and microcontroller architecture
- Raspberry Pi RP2040 architecture
- ARM Cortex-M0+ processor fundamentals
- Embedded systems programming in C
- ARM Thumb assembly language
- Instruction execution and processor registers
- Memory addressing and low-level data manipulation
- C and assembly language interoperability
- General-purpose input/output (GPIO)
- Hardware abstraction and peripheral control
- Interrupt-driven programming
- Hardware timers and timing-sensitive operations
- Serial communication and UART
- Embedded debugging using GDB
- Register inspection and instruction disassembly
- Single-core and dual-core processing
- Parallel execution and multicore performance
- Single-precision and double-precision floating-point computation
- Cache memory architecture and organisation
- Cache performance and memory access latency
- Direct-mapped, fully associative and set-associative caches
- Analogue-to-digital conversion (ADC)
- Programmable I/O (PIO)
- RGB LED control and embedded user interfaces
- Watchdog timers and application recovery
- Embedded software compilation and firmware generation
- Collaborative embedded application development

## Technology

- **Programming Languages:** C and ARM assembly
- **Microcontroller:** Raspberry Pi RP2040
- **Processor:** Dual-core ARM Cortex-M0+
- **Development Boards:** Raspberry Pi Pico and MAKER-PI-PICO
- **SDK:** Raspberry Pi Pico SDK
- **Build System:** CMake
- **Toolchain:** ARM GNU Toolchain
- **Development Environment:** Visual Studio Code and command-line tools
- **Simulation:** Wokwi Raspberry Pi Pico simulator
- **Debugging:** GNU Debugger (GDB)
- **Hardware Interfaces:** GPIO, UART, ADC and PIO
- **Techniques:** Embedded programming, interrupt handling, processor-level debugging, multicore execution and performance analysis

## Repository Contents

### Laboratory Exercises

The repository contains ten laboratory exercises exploring microprocessor programming, processor architecture and embedded hardware interaction.

Each laboratory directory preserves its associated source files, CMake configuration and README documentation. Additional recorded results and written analysis are included where available.

| Lab | Files | Focus |
|---|---|---|
| **01 – Introduction to Pico Programming** | [Lab 01](Labs/lab01/) | Introductory C programming and Raspberry Pi Pico development |
| **02 – Embedded C and Serial Communication** | [Lab 02](Labs/lab02/) | Pico SDK programming, UART configuration and embedded application development |
| **03 – Introduction to ARM Assembly** | [Lab 03](Labs/lab03/) | Combining C and ARM assembly in an embedded application |
| **04 – Processor Registers and Debugging** | [Lab 04](Labs/lab04/) | Register inspection, instruction disassembly and debugging with GDB |
| **05 – ARM Assembly and Hardware Control** | [Lab 05](Labs/lab05/) | Low-level processor programming and hardware interaction |
| **06 – Multicore Processing** | [Lab 06](Labs/lab06/) | Sequential and parallel execution across RP2040 processor cores |
| **07 – Cache Performance** | [Lab 07](Labs/lab07/) | Investigating cache effects on sequential and multicore execution |
| **08 – Cache Memory Organisation** | [Lab 08](Labs/lab08/) | Cache structures, memory performance and ARM assembly timing analysis |
| **09 – Peripheral Interfaces** | [Lab 09](Labs/lab09/) | ADC-related exercises and programmable I/O |
| **10 – Embedded Systems Programming** | [Lab 10](Labs/lab10/) | C and ARM assembly source development for the RP2040 |

### Lab 01 – Introduction to Pico Programming

Lab 1 introduces the Raspberry Pi Pico development environment and the fundamentals of building and executing embedded C applications.

The archived materials include a C source file, CMake build configuration and a Wokwi circuit configuration.

Key concepts include:

- Setting up an embedded C application.
- Working with the Raspberry Pi Pico SDK.
- Compiling applications for the RP2040.
- Understanding the relationship between application code and embedded hardware.
- Using a simulator to explore program execution.

**Files:** [`lab01`](Labs/lab01/)

### Lab 02 – Embedded C and Serial Communication

Lab 2 continues the development of embedded C applications, introducing additional interaction with the Pico SDK and serial communication configuration.

The laboratory includes both source code and a Wokwi simulator configuration.

Key concepts include:

- Writing and compiling embedded C programs.
- Using Pico SDK interfaces.
- Initialising UART-related functionality.
- Understanding differences between simulation and physical hardware.
- Configuring and running Pico programs in a development environment.

**Files:** [`lab02`](Labs/lab02/)

### Lab 03 – Introduction to ARM Assembly

Lab 3 introduces the integration of C and ARM assembly within a single embedded application.

The exercise includes separate C and assembly source files, demonstrating how higher-level software can interact with processor-level instructions.

Key concepts include:

- ARM Cortex-M0+ assembly programming.
- ARM Thumb instruction syntax.
- Calling assembly routines from C.
- Organising mixed-language embedded applications.
- Compiling and linking C and assembly source files.
- Using simulation to investigate embedded program behaviour.

**Files:** [`lab03`](Labs/lab03/)

### Lab 04 – Processor Registers and Debugging

Lab 4 investigates processor execution at the instruction and register level using the Raspberry Pi Pico hardware development environment.

The retained results include GDB register output, disassembled ARM instructions and written observations.

Key concepts include:

- Inspecting ARM processor registers.
- Understanding the program counter, stack pointer and link register.
- Examining instruction addresses and offsets.
- Using GDB to investigate execution state.
- Comparing assembly source instructions with disassembled machine code.
- Interpreting memory addresses and control flow.

The recorded output provides examples of how source-level instructions are represented and executed by the processor.

**Files:** [`lab04`](Labs/lab04/)

**Recorded results:** [`lab04_rslt.txt`](Labs/lab04/lab04_rslt.txt)

### Lab 05 – ARM Assembly and Hardware Control

Lab 5 continues the practical application of ARM assembly alongside C, focusing on embedded programming and hardware interaction.

The source files demonstrate how low-level routines can be incorporated into an RP2040 application.

Key concepts include:

- Writing ARM assembly routines.
- Integrating assembly and C source code.
- Accessing hardware functionality through embedded interfaces.
- Using CMake to configure mixed-language applications.
- Understanding processor-level control within embedded software.

**Files:** [`lab05`](Labs/lab05/)

### Lab 06 – Multicore Processing and Parallel Execution

Lab 6 investigates the performance characteristics of sequential and parallel computation using the RP2040's dual-core processor.

The laboratory compares execution times for single-precision and double-precision numerical approximation functions when executed sequentially on a single core and in parallel across both cores.

Key investigations include:

- Executing numerical computations using one processor core.
- Distributing computation across two processor cores.
- Measuring individual function execution times.
- Comparing sequential and parallel application runtimes.
- Investigating the performance differences between floating-point precisions.
- Interpreting observed changes in execution time.

The archived results preserve the original measurements and written analysis from the laboratory.

**Files:** [`lab06`](Labs/lab06/)

**Recorded results:** [`lab06_rslt.txt`](Labs/lab06/lab06_rslt.txt)

### Lab 07 – Cache Memory and Execution Performance

Lab 7 examines the effect of cache memory on application execution performance.

The exercise compares sequential and multicore execution under different cache configurations, using recorded timings to investigate the relationship between processor performance and memory access.

Key investigations include:

- Measuring execution times with cache enabled.
- Measuring execution times with cache disabled.
- Comparing single-core and dual-core performance.
- Investigating cache-related performance improvements.
- Examining the behaviour of numerical approximation functions.
- Analysing differences in execution time across processor configurations.

The recorded results demonstrate how processor performance can depend on memory organisation and cache behaviour, rather than core count alone.

**Files:** [`lab07`](Labs/lab07/)

**Recorded results:** [`lab07_rslt.txt`](Labs/lab07/lab07_rslt.txt)

### Lab 08 – Cache Memory Organisation and Analysis

Lab 8 investigates the design, organisation and management of processor cache memory.

The laboratory includes written explanations of different caching strategies and an ARM assembly exercise examining the effect of memory access latency on execution time.

Key concepts include:

- The role of cache memory in modern processors.
- Write-through and write-back caching strategies.
- Direct-mapped cache organisation.
- Fully associative cache organisation.
- N-way set-associative caches.
- Cache replacement and management considerations.
- The relationship between cache behaviour and software performance.
- Estimating ARM assembly execution times under different cache conditions.

The written analysis compares the expected behaviour of a short assembly loop with an initially cold cache, an initially warm cache and cache memory disabled.

**Files:** [`lab08`](Labs/lab08/)

**Written analysis:** [`lab08_rslt.md`](Labs/lab08/lab08_rslt.md)

### Lab 09 – Peripheral Interfaces and Programmable I/O

Lab 9 includes C, ARM assembly and Programmable I/O source files for the Raspberry Pi Pico.

The retained coursework also references analogue-to-digital conversion and the interpretation of raw ADC readings as floating-point temperature values.

Key concepts include:

- Interfacing with RP2040 hardware peripherals.
- Working with ADC-related measurements.
- Converting raw numerical representations into meaningful values.
- Understanding hexadecimal representations of numerical data.
- Using programmable I/O in embedded applications.
- Combining C, ARM assembly and PIO source files.

The available repository files preserve the implementation material. A complete original written results document for the ADC calculations was not recovered.

**Files:** [`lab09`](Labs/lab09/)

### Lab 10 – Embedded Systems Programming

Lab 10 preserves the final laboratory source files from the module.

The exercise includes C and ARM assembly implementations alongside the relevant CMake build configuration.

The laboratory contributes to the module's progression from introductory embedded programming to applications combining higher-level software and low-level processor instructions.

**Files:** [`lab10`](Labs/lab10/)

### Programming Assignments

The repository also contains two programming assignments developed using C, ARM assembly and the Raspberry Pi Pico SDK.

| Assignment | Files | Description |
|---|---|---|
| **Assignment 01** | [`assign01`](Assignments/assign01/) | Embedded application source code combining C and ARM assembly |
| **Assignment 02** | [`assign02`](Assignments/assign02/) | Morse Code learning game integrating application logic, ARM assembly input handling and PIO-controlled RGB feedback |

The [`Assignments/`](Assignments/) directory preserves the source code and CMake build configurations associated with both assignments.

### Assignment 02 – Morse Code Learning Game

Assignment 2 was developed collaboratively by **Group 14** as an interactive educational game for the MAKER-PI-PICO board.

The application teaches players to recognise and enter Morse Code through a physical push-button interface, combining C application logic with ARM assembly for lower-level input processing and interrupt handling.

The completed project includes:

- Four progressively challenging difficulty levels.
- Recognition of Morse Code sequences representing letters, numbers and words.
- Button-controlled dot and dash input.
- Answer validation and feedback.
- A lives system and level progression.
- RGB LED indicators reflecting game state.
- UART console interaction.
- Performance statistics and watchdog-based recovery.

The project was developed collaboratively using GitHub Issues, feature branches, pull requests and dedicated integration-testing branches.

**My role:** Project Code Owner

My documented responsibilities included:

- Implementing Morse Code input validation and answer checking.
- Developing RGB LED initialisation and state-dependent colour updates.
- Contributing to input-handling functionality.
- Testing integrated implementations across three development versions.
- Performing code cleanup and contributing implementation documentation.

The original Git history, complete project source code, collaborative report and individual contribution documentation are retained in a separate repository.

**Standalone project:**

[Microprocessor Systems – Morse Code Learning Game](https://github.com/leahweldon/Microprocessor-Systems-Morse-Code-Game)

**Original collaborative repository:**

[CSU23021-GRP14](https://github.com/IngridBustnes/CSU23021-GRP14)

The standalone repository preserves the original team's contributions and development history rather than presenting the collaborative work as an individual implementation.

## Building and Running the Projects

The laboratory and assignment applications target the Raspberry Pi Pico and require an embedded development environment configured for the RP2040.

### Requirements

- Raspberry Pi Pico SDK
- ARM GNU Toolchain
- CMake
- A compatible build tool, such as Make or Ninja
- Raspberry Pi Pico or compatible RP2040 hardware for physical execution
- A serial terminal or debugging tools where required

Some laboratory exercises also support simulation using Wokwi, as described in their individual README files.

### Build Configuration

The laboratory and assignment directories contain separate CMake configurations.

```text
CSU23021 - Microprocessor-Systems/
├── Labs/
│   ├── CMakeLists.txt
│   ├── lab01/
│   ├── lab02/
│   ├── ...
│   └── lab10/
├── Assignments/
│   ├── CMakeLists.txt
│   ├── assign01/
│   └── assign02/
└── README.md
```

The CMake files define project targets, source files and dependencies used by the original Pico development environment.

The archived configurations may depend on the original parent-project structure or SDK setup. Rebuilding individual projects may therefore require adapting the development environment to the original configuration.

### Firmware Generation

When correctly configured, the Pico build system can generate firmware outputs such as `.elf` and `.uf2` files.

A `.uf2` image can be transferred to a Raspberry Pi Pico using its USB mass-storage bootloader.

Generated binaries, downloaded SDK files and intermediate build outputs are excluded from this module repository to keep the archive focused on source code and reproducible project configuration.

### Verification

The archived laboratory results contain recorded measurements, debugging output and written analysis from the original coursework.

The preserved results should be understood as historical coursework evidence rather than newly reproduced benchmark measurements.

## Academic Context

**University:** Trinity College Dublin  
**Course:** Computer Science  
**Module:** CSU23021 – Microprocessor Systems  
**Academic Year:** 2022–2023  
**Year:** 2

## Archive Note

This repository preserves the recovered source code, build configurations, laboratory documentation and experimental results associated with CSU23021 – Microprocessor Systems.

The material has been organised into ten laboratory directories and two assignment directories, retaining the original C, ARM assembly and PIO implementations where available.

Historical laboratory results and written answers have been preserved alongside their corresponding source files.

The original development environment included the Raspberry Pi Pico SDK, supporting applications and generated build files. These dependencies and build artifacts have been excluded from the module archive to avoid unnecessary duplication.

The Group 14 Morse Code Learning Game is also maintained as a standalone project, preserving the original collaborative Git history, team attribution and supporting documentation.

---

> This repository is maintained as a personal academic archive. The coursework reflects the concepts studied, technical implementations developed and experimental methods explored during the module.
