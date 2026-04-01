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

# AWS Session Manager Plugin
if ! command -v session-manager-plugin >/dev/null 2>&1; then
  tmpdir="$(mktemp -d)"
  curl -fsSL "https://s3.amazonaws.com/session-manager-downloads/plugin/latest/ubuntu_64bit/session-manager-plugin.deb" \
    -o "$tmpdir/session-manager-plugin.deb"
  sudo dpkg -i "$tmpdir/session-manager-plugin.deb"
  rm -rf "$tmpdir"
fi

# Stripe CLI
if ! command -v stripe >/dev/null 2>&1; then
  curl -fsSL https://packages.stripe.dev/api/security/keypair/stripe-cli-gpg/public \
    | sudo gpg --dearmor -o /etc/apt/keyrings/stripe.gpg
  printf 'deb [signed-by=/etc/apt/keyrings/stripe.gpg] https://packages.stripe.dev/stripe-cli-debian-local stable main\n' \
    | sudo tee /etc/apt/sources.list.d/stripe.list >/dev/null
  sudo apt-get update
  sudo apt-get install -y stripe
fi

echo "Cloud and devops tooling installed."

