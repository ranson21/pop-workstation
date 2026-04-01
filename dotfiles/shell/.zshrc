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

source "$HOME/.cargo/env" 2>/dev/null || true
export PATH="$HOME/.cargo/bin:$PATH"
export PATH="$PATH:$GOPATH/bin:${GOROOT:-}/bin"
export PATH="$PATH:$(go env GOPATH 2>/dev/null)/bin"

export EDITOR='vim'
export ARCHFLAGS="-arch x86_64"
export SSH_KEY_PATH="$HOME/.ssh/rsa_id"
export NVM_DIR="$HOME/.nvm"
export GO111MODULE=auto
DEFAULT_USER="$(whoami)"

[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

autoload -U add-zsh-hook
autoload -U bashcompinit
bashcompinit

eval "$(register-python-argcomplete pipx)"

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
