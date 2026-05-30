#!/usr/bin/env bash
set -euo pipefail

NAME="${1:?Usage: delete.sh <name>}"

smolvm machine stop --name "${NAME}" 2>/dev/null || true
