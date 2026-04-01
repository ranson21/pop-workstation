#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SNAP_MANIFEST="$ROOT_DIR/manifests/snaps.txt"

if ! command -v snap >/dev/null 2>&1; then
  echo "snapd not found, skipping snap installs."
  exit 0
fi

while IFS= read -r pkg; do
  sudo snap install "$pkg" 2>/dev/null || sudo snap refresh "$pkg" 2>/dev/null || true
done < <(grep -vE '^\s*#|^\s*$' "$SNAP_MANIFEST")

echo "Snap installs complete."
