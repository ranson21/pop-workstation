#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

sudo apt-get update
sudo apt-get install -y \
  ca-certificates \
  curl \
  git \
  gnupg \
  lsb-release \
  python3 \
  python3-pip \
  python3-venv \
  software-properties-common

if ! command -v ansible-playbook >/dev/null 2>&1; then
  sudo apt-get install -y ansible
fi

mkdir -p "$HOME/.local/bin"

echo "Base bootstrap complete."
echo "Next: $ROOT_DIR/bootstrap/10-repos.sh"

