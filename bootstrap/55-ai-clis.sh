#!/usr/bin/env bash
set -euo pipefail

# Claude Code requires Node/npm, which are installed by 30-language-toolchains.sh via nvm.
# Source nvm so npm is on PATH.
export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
# shellcheck disable=SC1091
[[ -s "$NVM_DIR/nvm.sh" ]] && source "$NVM_DIR/nvm.sh"

if ! command -v claude >/dev/null 2>&1; then
  npm install -g @anthropic-ai/claude-code
fi

echo "AI CLI install complete."
