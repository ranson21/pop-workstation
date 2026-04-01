#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
EXT_MANIFEST="$ROOT_DIR/manifests/vscode-extensions.txt"

if ! command -v code >/dev/null 2>&1; then
  echo "VS Code is not installed; skipping extension install."
  exit 0
fi

while read -r extension; do
  [[ -z "$extension" || "$extension" =~ ^# ]] && continue
  code --install-extension "$extension" || true
done < "$EXT_MANIFEST"

echo "VS Code extensions processed."

