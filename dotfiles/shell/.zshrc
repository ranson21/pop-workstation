# Shared shell configuration for this workstation.
export PATH=$HOME/bin:$HOME/.local/bin:$PATH
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="abby"
plugins=(git gh colorize zsh-syntax-highlighting)
source "$ZSH/oh-my-zsh.sh"

if [ -f /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]; then
  . /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
  ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#999'
fi

if [ -f /etc/zsh_command_not_found ]; then
  . /etc/zsh_command_not_found
fi

alias vi="vim"
alias config="vi ~/.zshrc"
alias ohmyzsh="vi ~/.oh-my-zsh"
alias ll='ls -l'
alias la='ls -A'
alias l='ls -CF'
alias reload="source ~/.zshrc"
alias mkcd="makeChange"
alias tg="terragrunt"
alias tf="terraform"
alias gs="git status"
alias ga="git add ."
alias gc="git commit -m"
alias python="python3"
alias ueditor="$HOME/UnrealEngine/Engine/Binaries/Linux/UnrealEditor"

makeChange() {
  mkdir "$1"
  cd "$1"
}

export PF="$HOME/workspace/portfolio"
export PF_REPOS="$HOME/workspace/portfolio/environments/global/repos"
export PF_MODS="$HOME/workspace/portfolio/assets/modules"
export GOPATH="$HOME/go"
export GO111MODULE=auto
export EDITOR='vim'
export ARCHFLAGS="-arch x86_64"
export SSH_KEY_PATH="$HOME/.ssh/rsa_id"
DEFAULT_USER="$(whoami)"

# Cargo / Rust
source "$HOME/.cargo/env" 2>/dev/null || true
export PATH="$HOME/.cargo/bin:$PATH"

# Go
export PATH="$PATH:$GOPATH/bin:${GOROOT:-}/bin"
export PATH="$PATH:$(go env GOPATH 2>/dev/null)/bin"

# NVM / Node
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

autoload -U add-zsh-hook
autoload -U bashcompinit
bashcompinit

eval "$(register-python-argcomplete pipx 2>/dev/null)" 2>/dev/null || true

load-nvmrc() {
  local node_version="$(nvm version 2>/dev/null)"
  local nvmrc_path="$(nvm_find_nvmrc)"

  if [ -n "$nvmrc_path" ]; then
    local nvmrc_node_version
    nvmrc_node_version=$(nvm version "$(cat "$nvmrc_path")")

    if [ "$nvmrc_node_version" = "N/A" ]; then
      nvm install
    elif [ "$nvmrc_node_version" != "$node_version" ]; then
      nvm use
    fi
  fi
}
add-zsh-hook chpwd load-nvmrc
load-nvmrc

# pyenv
export PYENV_ROOT="$HOME/.pyenv"
if [[ -d "$PYENV_ROOT" ]]; then
  export PATH="$PYENV_ROOT/bin:$PATH"
  eval "$(pyenv init --path)"
  eval "$(pyenv init -)"
fi

# rbenv
if command -v rbenv >/dev/null 2>&1; then
  eval "$(rbenv init - zsh)"
fi

# sdkman
export SDKMAN_DIR="$HOME/.sdkman"
# shellcheck disable=SC1091
[[ -s "$SDKMAN_DIR/bin/sdkman-init.sh" ]] && source "$SDKMAN_DIR/bin/sdkman-init.sh"

# SSH agent — start once per login session; add default keys silently
if [ -z "$SSH_AUTH_SOCK" ]; then
  eval "$(ssh-agent -s)" >/dev/null
  ssh-add 2>/dev/null || true
fi

# GITHUB_TOKEN — do not hardcode here; use `gh auth login` and let gh supply the token.
# If a project requires GITHUB_TOKEN, set it in the project's .env and load it with direnv.
