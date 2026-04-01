#!/usr/bin/env bash
set -euo pipefail

failures=0

check_cmd() {
  local name="$1"
  local cmd="$2"
  if eval "$cmd" >/dev/null 2>&1; then
    printf '[ok] %s\n' "$name"
  else
    printf '[missing] %s\n' "$name"
    failures=$((failures + 1))
  fi
}

check_cmd "zsh" "command -v zsh"
check_cmd "vim" "command -v vim"
check_cmd "git" "command -v git"
check_cmd "gh" "command -v gh"
check_cmd "docker" "command -v docker"
check_cmd "go" "command -v go"
check_cmd "rustc" "command -v rustc"
check_cmd "cargo" "command -v cargo"
check_cmd "node" "command -v node"
check_cmd "npm" "command -v npm"
check_cmd "python3" "command -v python3"
check_cmd "poetry" "command -v poetry"
check_cmd "gcc" "command -v gcc"
check_cmd "g++" "command -v g++"
check_cmd "make" "command -v make"
check_cmd "cmake" "command -v cmake"
check_cmd "gdb" "command -v gdb"
check_cmd "clang" "command -v clang"
check_cmd "aws" "command -v aws"
check_cmd "gcloud" "command -v gcloud"
check_cmd "terraform" "command -v terraform"
check_cmd "terragrunt" "command -v terragrunt"
check_cmd "packer" "command -v packer"
check_cmd "ansible" "command -v ansible"
check_cmd "code" "command -v code"
check_cmd "google-chrome" "command -v google-chrome"
check_cmd "flatpak" "command -v flatpak"
check_cmd "1Password" "command -v 1password || command -v 1password-cli || command -v op"
check_cmd "steam" "command -v steam"
check_cmd "nvidia-smi" "command -v nvidia-smi"
check_cmd "java" "command -v java"
check_cmd "sdk" "command -v sdk || [[ -s $HOME/.sdkman/bin/sdkman-init.sh ]]"
check_cmd "ruby" "command -v ruby"
check_cmd "rbenv" "command -v rbenv"
check_cmd "postman" "flatpak list --app 2>/dev/null | grep -q com.getpostman.Postman || snap list 2>/dev/null | grep -q postman"
check_cmd "claude" "command -v claude"
check_cmd "stripe" "command -v stripe"
check_cmd "session-manager-plugin" "command -v session-manager-plugin"
check_cmd "pyenv" "[[ -d $HOME/.pyenv ]]"
check_cmd "vim-plugins" "[[ -d $HOME/.vim/pack/dev/start/nerdtree ]]"

cat <<'EOF'

Manual checks:
- Sign in to 1Password
- Sign in to Chrome sync if used
- Run `gh auth login`
- Run `gcloud auth login`
- Run `aws configure` or your preferred SSO flow
- Confirm Docker group membership after re-login
- Verify VS Code search and terminal integration
- Verify suspend/resume and external monitor behavior
EOF

if (( failures > 0 )); then
  echo
  echo "Validation completed with $failures missing commands."
  exit 1
fi

echo
echo "Validation completed successfully."

