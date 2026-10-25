#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
command -v ghdl >/dev/null || { echo 'GHDL is required' >&2; exit 1; }
workdir="$(mktemp -d)"
trap 'rm -rf "$workdir"' EXIT
cd "$workdir"
for file in bm_datapath.vhd bm_sequencer.vhd bm_structural_multiplier.vhd tb_bm_structural_multiplier.vhd; do
    ghdl -a --std=08 "${OLDPWD}/$file"
done
ghdl -e --std=08 tb_bm_structural_multiplier
ghdl -r --std=08 tb_bm_structural_multiplier --assert-level=error
