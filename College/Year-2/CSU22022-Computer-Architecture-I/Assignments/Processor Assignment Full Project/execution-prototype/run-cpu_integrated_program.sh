#!/usr/bin/env bash
set -euo pipefail
command -v ghdl >/dev/null 2>&1 || { echo "Install GHDL to run the VHDL tests" >&2; exit 127; }
here="$(cd "$(dirname "$0")" && pwd)"
workdir="$(mktemp -d)"
trap 'rm -rf "$workdir"' EXIT
cd "$workdir"
ghdl -a --std=08 "$here/cpu_execution_core.vhd" "$here/cpu_integrated_program.vhd" "$here/tb_cpu_integrated_program.vhd"
ghdl -e --std=08 tb_cpu_integrated_program
ghdl -r --std=08 tb_cpu_integrated_program --assert-level=error --stop-time=350ns
