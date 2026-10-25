#!/usr/bin/env bash
set -euo pipefail
command -v ghdl >/dev/null 2>&1 || { echo "GHDL is required" >&2; exit 127; }
here="$(cd "$(dirname "$0")" && pwd)"
workdir="$(mktemp -d)"
trap 'rm -rf "$workdir"' EXIT
cd "$workdir"
ghdl -a --std=08 "$here/cpu_program_counter.vhd" "$here/cpu_instruction_register.vhd" "$here/tb_cpu_registers.vhd"
ghdl -e --std=08 tb_cpu_registers
ghdl -r --std=08 tb_cpu_registers --assert-level=error --stop-time=200ns
