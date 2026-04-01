export PATH="$HOME/.local/bin:$HOME/.cargo/bin:$PATH"

if [ -s "$HOME/.nvm/nvm.sh" ]; then
  . "$HOME/.nvm/nvm.sh"
fi

if [ -s "$HOME/.cargo/env" ]; then
  . "$HOME/.cargo/env"
fi

alias ll='ls -lah'
alias gs='git status'
alias k='kubectl'

autoload -Uz compinit
compinit

