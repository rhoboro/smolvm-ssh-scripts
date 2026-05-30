#!/usr/bin/env bash
set -euo pipefail

NAME="${1:?Usage: start.sh <name>}"

smolvm machine start --name "${NAME}"
