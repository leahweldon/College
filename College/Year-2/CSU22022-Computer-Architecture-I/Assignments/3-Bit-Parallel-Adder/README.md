# 3-Bit Parallel Adder

A structural three-bit ripple-carry adder built from full-adder stages, with a clocked output register. Reset clears the registered result and enable controls when a new result is captured.

## Contents

- `FullAdder_21363670.vhd`: one-bit full adder
- `RippleCarryAdder3Bit_21363670.vhd`: three-stage carry chain
- `Clocked_R_C_A_3Bit_21363670.vhd`: clocked three-bit adder
- `tb_Clocked_R_C_A_3Bit_21363670.vhd`: exhaustive testbench for all 128 input combinations, plus reset and output-hold checks

## Test

With GHDL installed, run `bash run-tests.sh` from this directory. This module uses VHDL-2008.

