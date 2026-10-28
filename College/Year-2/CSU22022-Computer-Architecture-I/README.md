
# CSU22022 – Computer Architecture I

Coursework completed for **CSU22022 – Computer Architecture I** during Year 2 of Computer Science at **Trinity College Dublin**.

## Overview

This module developed an understanding of computer architecture through the design and implementation of digital hardware using VHDL. The coursework progresses from combinational and sequential logic circuits to arithmetic units, binary multiplication, register files, processor datapaths and microprogrammed control.

The repository contains two programming assignments, two binary multiplier laboratory exercises and a three-stage processor project. VHDL source files and their corresponding testbenches are organised alongside available original schematic diagrams and simulation waveforms.

## Topics Covered

- Combinational and sequential digital circuit design
- VHDL entities, architectures, structural design and testbenches
- Full adders, ripple-carry addition and carry propagation
- Registers, flip-flops, multiplexers and decoders
- Binary multiplication using arithmetic and shift-register datapaths
- Sequence registers, state decoding and control logic
- Register-file architecture with general-purpose and temporary registers
- Arithmetic logic units (ALUs), bitwise operations and binary shifting
- Datapath design, operand selection and status flags
- Random-access memory, instruction registers and program counters
- Control memory, micro-operations and processor instruction sequencing
- Simulation waveforms, timing analysis and hardware schematics

## Technology

- **Language:** VHDL
- **Design Environment:** Xilinx Vivado
- **Testing:** VHDL testbenches and retained simulation evidence
- **Techniques:** Structural hardware modelling, combinational logic, sequential logic, datapath integration and microprogrammed processor design

## Repository Contents

### Assignments

| Assignment | Source and tests | Focus |
|---|---|---|
| 3-Bit Parallel Adder | [`3BitParallelAdder21363670/`](Assignments/3BitParallelAdder21363670/) | Full-adder logic, three-bit ripple-carry addition, registers and clocked arithmetic circuits |
| Multiplexer | [`assignment 1/`](Assignments/assignment%201/) | Multiplexer design and VHDL testbench development |

### Laboratory Exercises

| Lab | Source and tests | Focus |
|---|---|---|
| Binary Multiplier Datapath | [`Lab Assignment - Binary Multiplier Datapath/`](Labs/Lab%20Assignment%20-%20Binary%20Multiplier%20Datapath/) | Binary multiplication hardware using full adders, registers, ripple-carry addition and shifting |
| Binary Multiplier with Sequence Register and Decoder Control | [`Lab Assignment - Binary Multiplier, Datapath with Sequence Register and Decoder Control/`](Labs/Lab%20Assignment%20-%20Binary%20Multiplier,%20Datapath%20with%20Sequence%20Register%20and%20Decoder%20Control/) | Extending the multiplier datapath with sequencing, counting, state decoding and control logic |

### Processor Project

The processor project is organised into three milestones, reflecting the progression from component-level hardware design to processor architecture.

| Milestone | Source and tests | Focus |
|---|---|---|
| Register File | [`Processor Assignment Project Milestone Register File/`](Processor-Project/Processor%20Assignment%20Project%20Milestone%20Register%20File/) | Register storage, multiplexed read ports, destination decoding and a register-file architecture with 32 general-purpose and 15 temporary registers |
| Datapath | [`Processor Assignment Project Milestone Datapath/`](Processor-Project/Processor%20Assignment%20Project%20Milestone%20Datapath/) | Arithmetic and logic circuits, shifting, carry and zero detection, functional-unit design and datapath components |
| Full Processor | [`Processor Assignment Full Project/`](Processor-Project/Processor%20Assignment%20Full%20Project/) | Processor-level VHDL components, including RAM, instruction and control registers, control memory, program-counter logic and processor testbenches |

### Schematics and Timing Evidence

| Resource | Files | Description |
|---|---|---|
| Original Hardware Evidence | [`Evidence/Original-Images/`](Evidence/Original-Images/) | Preserved circuit schematics and simulation-waveform screenshots from the coursework archive |

## Academic Context

**University:** Trinity College Dublin  
**Course:** Computer Science  
**Module:** CSU22022 – Computer Architecture I  
**Academic Year:** 2022–2023  
**Year:** 2

---

> This repository is maintained as a personal academic archive. The coursework reflects the concepts studied and implementations developed during the module.
