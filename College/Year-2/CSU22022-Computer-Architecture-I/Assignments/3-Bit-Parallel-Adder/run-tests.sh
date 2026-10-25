#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
command -v ghdl >/dev/null || { echo "Install GHDL to run VHDL tests" >&2; exit 127; }
workdir=$(mktemp -d)
trap 'rm -rf "$workdir"' EXIT
for src in FullAdder_21363670.vhd RippleCarryAdder3Bit_21363670.vhd Clocked_R_C_A_3Bit_21363670.vhd tb_Clocked_R_C_A_3Bit_21363670.vhd; do
    ghdl -a --std=08 --workdir="$workdir" "$src"
done
ghdl -e --std=08 --workdir="$workdir" tb_Clocked_R_C_A_3Bit_21363670
ghdl -r --std=08 --workdir="$workdir" tb_Clocked_R_C_A_3Bit_21363670 --assert-level=error
