#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TERRAGRUNT_VERSION="${TERRAGRUNT_VERSION:-v0.67.16}"
AWSCLI_VERSION="${AWSCLI_VERSION:-2}"

sudo apt-get update
sudo apt-get install -y \
  ansible \
  docker-buildx-plugin \
  docker-ce \
  docker-ce-cli \
  docker-compose-plugin \
  gh \
  google-cloud-cli \
  packer \
  terraform \
  unzip

if [[ "$AWSCLI_VERSION" == "2" ]] && ! command -v aws >/dev/null 2>&1; then
  tmpdir="$(mktemp -d)"
  curl -fsSL "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "$tmpdir/awscliv2.zip"
  unzip -q "$tmpdir/awscliv2.zip" -d "$tmpdir"
  sudo "$tmpdir/aws/install" --update
  rm -rf "$tmpdir"
fi

if ! command -v terragrunt >/dev/null 2>&1; then
  curl -fsSL \
    "https://github.com/gruntwork-io/terragrunt/releases/download/${TERRAGRUNT_VERSION}/terragrunt_linux_amd64" \
    -o /tmp/terragrunt
  sudo install -m 0755 /tmp/terragrunt /usr/local/bin/terragrunt
  rm -f /tmp/terragrunt
fi

echo "Cloud and devops tooling installed."

