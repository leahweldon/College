# Binary Multiplier

A five-bit unsigned sequential multiplier using a datapath and sequencer. The design exposes start, busy and completion signals and produces a ten-bit product.

## Contents

- `bm_datapath.vhd`: registers and shift-and-add datapath
- `bm_sequencer.vhd`: iteration sequencing
- `bm_structural_multiplier.vhd`: top-level integration
- `tb_bm_structural_multiplier.vhd`: exhaustive 1,024-pair testbench

## Test

With GHDL installed, run `bash run-structural-tests.sh`.
