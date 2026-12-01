#!/usr/bin/env bash
# Symlink dotfiles into $HOME. Each top-level dir is a "package" whose
# contents mirror $HOME (GNU stow layout). Existing files are backed up.
#
#   ./install.sh              # all packages, plus Homebrew deps
#   ./install.sh zellij       # only the given packages
#   NO_BREW=1 ./install.sh    # skip Homebrew
set -euo pipefail

DOTFILES="$(cd "$(dirname "$0")" && pwd)"
TS="$(date +%Y%m%d%H%M%S)"

if [ $# -gt 0 ]; then
  packages=("$@")
else
  packages=()
  for d in "$DOTFILES"/*/; do packages+=("$(basename "$d")"); done
fi

if [ -z "${NO_BREW:-}" ] && [ $# -eq 0 ]; then
  if command -v brew >/dev/null; then
    brew bundle --file="$DOTFILES/Brewfile"
  else
    echo "Homebrew not found, skipping dependencies (see Brewfile)."
  fi
fi

if [[ " ${packages[*]} " == *" zsh "* ]] && [ ! -d "$HOME/.oh-my-zsh" ]; then
  echo "installing Oh My Zsh"
  git clone --depth 1 https://github.com/ohmyzsh/ohmyzsh.git "$HOME/.oh-my-zsh"
fi

link() {
  local src="$1" dst="$2"
  if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
    echo "ok       $dst"; return
  fi
  mkdir -p "$(dirname "$dst")"
  if [ -e "$dst" ] || [ -L "$dst" ]; then
    mv "$dst" "$dst.bak.$TS"
    echo "backup   $dst -> $dst.bak.$TS"
  fi
  ln -s "$src" "$dst"
  echo "linked   $dst"
}

for pkg in "${packages[@]}"; do
  dir="$DOTFILES/$pkg"
  [ -d "$dir" ] || { echo "no such package: $pkg" >&2; exit 1; }
  while IFS= read -r -d '' f; do
    link "$f" "$HOME/${f#"$dir"/}"
  done < <(find "$dir" -type f -print0)
done

command -v aerospace >/dev/null && aerospace reload-config 2>/dev/null || true
