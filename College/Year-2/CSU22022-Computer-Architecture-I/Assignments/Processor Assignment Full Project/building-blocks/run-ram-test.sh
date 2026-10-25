#!/usr/bin/env bash
set -euo pipefail
command -v ghdl >/dev/null 2>&1 || { echo "Install GHDL to run the VHDL tests" >&2; exit 127; }
here="$(cd "$(dirname "$0")" && pwd)"
workdir="$(mktemp -d)"
trap 'rm -rf "$workdir"' EXIT
cd "$workdir"
ghdl -a --std=08 "$here/cpu_word_ram.vhd" "$here/tb_cpu_word_ram.vhd"
ghdl -e --std=08 tb_cpu_word_ram
ghdl -r --std=08 tb_cpu_word_ram --assert-level=error --stop-time=300ns
