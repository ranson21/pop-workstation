#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
APT_MANIFEST="$ROOT_DIR/manifests/apt.txt"

mapfile -t packages < <(grep -vE '^\s*#|^\s*$' "$APT_MANIFEST")

sudo apt-get update
sudo apt-get install -y "${packages[@]}"

sudo usermod -aG docker "$USER" || true

flatpak remote-add --if-not-exists flathub https://flathub.org/repo/flathub.flatpakrepo

echo "Package install complete."
echo "Log out and back in later for Docker group membership to apply."

