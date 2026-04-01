#!/usr/bin/env bash
set -euo pipefail

UBUNTU_CODENAME="${UBUNTU_CODENAME:-$(. /etc/os-release && printf '%s' "${UBUNTU_CODENAME:-${VERSION_CODENAME:-noble}}")}"
ARCH="$(dpkg --print-architecture)"
KEYRING_DIR="/etc/apt/keyrings"

sudo mkdir -p "$KEYRING_DIR"

install_repo_key() {
  local url="$1"
  local output="$2"
  curl -fsSL "$url" | sudo gpg --dearmor -o "$output"
}

write_repo() {
  local path="$1"
  local content="$2"
  printf '%s\n' "$content" | sudo tee "$path" >/dev/null
}

# Docker
install_repo_key "https://download.docker.com/linux/ubuntu/gpg" "$KEYRING_DIR/docker.gpg"
write_repo \
  "/etc/apt/sources.list.d/docker.list" \
  "deb [arch=$ARCH signed-by=$KEYRING_DIR/docker.gpg] https://download.docker.com/linux/ubuntu $UBUNTU_CODENAME stable"

# GitHub CLI
install_repo_key "https://cli.github.com/packages/githubcli-archive-keyring.gpg" "$KEYRING_DIR/githubcli-archive-keyring.gpg"
write_repo \
  "/etc/apt/sources.list.d/github-cli.list" \
  "deb [arch=$ARCH signed-by=$KEYRING_DIR/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main"

# 1Password
install_repo_key "https://downloads.1password.com/linux/keys/1password.asc" "$KEYRING_DIR/1password.gpg"
write_repo \
  "/etc/apt/sources.list.d/1password.list" \
  "deb [arch=$ARCH signed-by=$KEYRING_DIR/1password.gpg] https://downloads.1password.com/linux/debian/$ARCH stable main"

# VS Code
install_repo_key "https://packages.microsoft.com/keys/microsoft.asc" "$KEYRING_DIR/packages.microsoft.gpg"
write_repo \
  "/etc/apt/sources.list.d/vscode.list" \
  "deb [arch=$ARCH signed-by=$KEYRING_DIR/packages.microsoft.gpg] https://packages.microsoft.com/repos/code stable main"

# Chrome
install_repo_key "https://dl.google.com/linux/linux_signing_key.pub" "$KEYRING_DIR/google-linux.gpg"
write_repo \
  "/etc/apt/sources.list.d/google-chrome.list" \
  "deb [arch=$ARCH signed-by=$KEYRING_DIR/google-linux.gpg] https://dl.google.com/linux/chrome/deb/ stable main"

# Google Cloud CLI
install_repo_key "https://packages.cloud.google.com/apt/doc/apt-key.gpg" "$KEYRING_DIR/cloud.google.gpg"
write_repo \
  "/etc/apt/sources.list.d/google-cloud-sdk.list" \
  "deb [signed-by=$KEYRING_DIR/cloud.google.gpg] https://packages.cloud.google.com/apt cloud-sdk main"

# HashiCorp
install_repo_key "https://apt.releases.hashicorp.com/gpg" "$KEYRING_DIR/hashicorp.gpg"
write_repo \
  "/etc/apt/sources.list.d/hashicorp.list" \
  "deb [arch=$ARCH signed-by=$KEYRING_DIR/hashicorp.gpg] https://apt.releases.hashicorp.com $UBUNTU_CODENAME main"

sudo apt-get update

echo "Repository setup complete."

