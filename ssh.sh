#!/usr/bin/env bash
set -euo pipefail

NAME="${1:?Usage: ssh.sh <name> <port>}"
PORT="${2:?Usage: ssh.sh <name> <port>}"

ssh -i ./id_smolvm -p ${PORT} root@localhost
