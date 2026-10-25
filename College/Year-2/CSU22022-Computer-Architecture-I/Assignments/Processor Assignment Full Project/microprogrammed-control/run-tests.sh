#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
command -v ghdl >/dev/null || { echo 'GHDL is required' >&2; exit 127; }
workdir="$(mktemp -d)"
trap 'rm -rf "$workdir"' EXIT
cd "$workdir"
ghdl -a --std=08 "${OLDPWD}/micro_control_rom.vhd" "${OLDPWD}/micro_control_unit.vhd" "${OLDPWD}/tb_micro_control_unit.vhd"
ghdl -e --std=08 tb_micro_control_unit
ghdl -r --std=08 tb_micro_control_unit --assert-level=error --stop-time=250ns
