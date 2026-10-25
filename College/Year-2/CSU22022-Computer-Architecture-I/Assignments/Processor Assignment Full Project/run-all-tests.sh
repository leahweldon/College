#!/usr/bin/env bash
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
command -v ghdl >/dev/null 2>&1 || { echo "Install GHDL to execute processor tests" >&2; exit 127; }
tests=(
  "building-blocks/run-register-test.sh"
  "building-blocks/run-fetch-test.sh"
  "building-blocks/run-ram-test.sh"
  "microprogrammed-control/run-tests.sh"
  "execution-prototype/run-cpu_execution_core.sh"
  "execution-prototype/run-cpu_execution_regression.sh"
  "execution-prototype/run-cpu_integrated_program.sh"
)
for test in "${tests[@]}"; do
    printf '\n=== %s ===\n' "$test"
    bash "$here/$test"
done
printf '\nAll 7 processor testbenches completed successfully.\n'
