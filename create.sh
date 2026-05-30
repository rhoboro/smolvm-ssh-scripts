#!/usr/bin/env bash
set -euo pipefail

NAME="${1:?Usage: create.sh <name> <port>}"
PORT="${2:?}"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SMOLFILE=$(mktemp)

cat > "${SMOLFILE}" <<EOF
image = "alpine"
net = true
workdir = "/root"
cmd = ["sh", "-c", "apk add --no-cache openssh git github-cli; ssh-keygen -A; mkdir -p /run/sshd /root/.ssh; chmod 700 /root/.ssh; echo 'PermitRootLogin yes' >> /etc/ssh/sshd_config; /usr/sbin/sshd -D"]

[dev]
ports = ["${PORT}:22"]
EOF

smolvm machine create "${NAME}" -s "${SMOLFILE}" --net-backend virtio-net
rm -f "${SMOLFILE}"

smolvm machine start --name "${NAME}"

smolvm machine cp "${SCRIPT_DIR}/id_smolvm.pub" "${NAME}:/root/.ssh/authorized_keys"
smolvm machine exec --name "${NAME}" -- chmod 600 /root/.ssh/authorized_keys

echo "ssh -i ${SCRIPT_DIR}/id_smolvm -p ${PORT} root@localhost"
