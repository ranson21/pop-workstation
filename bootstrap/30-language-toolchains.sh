#!/usr/bin/env bash
set -euo pipefail

NVM_VERSION="${NVM_VERSION:-v0.39.7}"
NODE_LTS_ALIAS="${NODE_LTS_ALIAS:---lts}"
GO_INSTALL_MODE="${GO_INSTALL_MODE:-apt}"
GO_VERSION="${GO_VERSION:-1.24.2}"
POETRY_INSTALL_URL="${POETRY_INSTALL_URL:-https://install.python-poetry.org}"

sudo apt-get update
sudo apt-get install -y \
  golang-go \
  python3-pip \
  python3-venv \
  python3-dev \
  pipx \
  make \
  build-essential \
  libssl-dev \
  zlib1g-dev \
  libbz2-dev \
  libreadline-dev \
  libsqlite3-dev \
  libncursesw5-dev \
  xz-utils \
  tk-dev \
  libxml2-dev \
  libxmlsec1-dev \
  libffi-dev \
  liblzma-dev

if ! command -v rustup >/dev/null 2>&1; then
  curl -fsSL https://sh.rustup.rs | sh -s -- -y
fi

export CARGO_HOME="${CARGO_HOME:-$HOME/.cargo}"
export PATH="$HOME/.local/bin:$CARGO_HOME/bin:$PATH"

if [[ ! -d "$HOME/.nvm" ]]; then
  curl -fsSL "https://raw.githubusercontent.com/nvm-sh/nvm/${NVM_VERSION}/install.sh" | bash
fi

# shellcheck disable=SC1091
source "$HOME/.nvm/nvm.sh"
nvm install "$NODE_LTS_ALIAS"
nvm alias default "$NODE_LTS_ALIAS"

if [[ "$GO_INSTALL_MODE" == "tarball" ]]; then
  curl -fsSL "https://go.dev/dl/go${GO_VERSION}.linux-amd64.tar.gz" -o /tmp/go.tar.gz
  sudo rm -rf /usr/local/go
  sudo tar -C /usr/local -xzf /tmp/go.tar.gz
fi

if ! command -v poetry >/dev/null 2>&1; then
  curl -fsSL "$POETRY_INSTALL_URL" | python3 -
fi

pipx ensurepath || true

# pyenv — Python version management
if [[ ! -d "$HOME/.pyenv" ]]; then
  curl -fsSL https://pyenv.run | bash
fi

# sdkman — JVM ecosystem (Java, Kotlin, Groovy, Scala, etc.)
if [[ ! -d "$HOME/.sdkman" ]]; then
  curl -s "https://get.sdkman.io" | bash
fi
# shellcheck disable=SC1091
source "$HOME/.sdkman/bin/sdkman-init.sh"
if ! sdk list java | grep -q 'installed'; then
  sdk install java
fi

# rbenv — Ruby version management
sudo apt-get install -y rbenv ruby-build
if ! rbenv versions --bare | grep -q '^[0-9]'; then
  RUBY_VERSION="$(rbenv install -l 2>/dev/null | grep -E '^\s*[0-9]+\.[0-9]+\.[0-9]+\s*$' | tail -1 | tr -d ' ')"
  rbenv install "$RUBY_VERSION"
  rbenv global "$RUBY_VERSION"
fi

echo "Language toolchains installed."

