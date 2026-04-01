#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
FLATPAK_MANIFEST="$ROOT_DIR/manifests/flatpak.txt"

sudo apt-get update
sudo apt-get install -y \
  1password \
  code \
  google-chrome-stable \
  steam-installer

mapfile -t flatpaks < <(grep -vE '^\s*#|^\s*$' "$FLATPAK_MANIFEST")
if (( ${#flatpaks[@]} > 0 )); then
  flatpak install -y flathub "${flatpaks[@]}"
fi

echo "GUI app install complete."

