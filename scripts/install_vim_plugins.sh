#!/usr/bin/env bash
set -euo pipefail

# Installs Vim plugins using the native Vim 8+ package directory.
# These match the plugins referenced in dotfiles/vim/.vimrc.

PACK_DIR="$HOME/.vim/pack/dev/start"
mkdir -p "$PACK_DIR"

clone_or_update() {
  local repo="$1"
  local name
  name="$(basename "$repo" .git)"
  if [[ -d "$PACK_DIR/$name" ]]; then
    git -C "$PACK_DIR/$name" pull --ff-only --quiet
  else
    git clone --depth=1 "https://github.com/$repo.git" "$PACK_DIR/$name"
  fi
}

clone_or_update preservim/nerdtree
clone_or_update ryanoasis/vim-devicons
clone_or_update prabirshrestha/vim-lsp
clone_or_update prabirshrestha/asyncomplete.vim
clone_or_update prabirshrestha/asyncomplete-lsp.vim
clone_or_update kaicataldo/material.vim

vim -u NONE -c "helptags ALL" -c "qa" 2>/dev/null || true

echo "Vim plugins installed."
