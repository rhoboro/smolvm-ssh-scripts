#!/usr/bin/env bash
set -euo pipefail

NAME="${1:?Usage: exec.sh <name> <cmd>}"

shift

CMD=("${@}")

smolvm machine exec -it --name "${NAME}" -- "${CMD[@]}"
