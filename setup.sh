#!/usr/bin/env bash
# Reproduce my Ghostty + zsh + oh-my-zsh + Powerlevel10k terminal on a new macOS box.
# Idempotent: safe to run more than once. Backs up any existing dotfiles.
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOTFILES="$REPO_DIR/dotfiles"
STAMP="$(date +%Y%m%d-%H%M%S)"
OMZ_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"

info() { printf '\033[1;34m==>\033[0m %s\n' "$1"; }
warn() { printf '\033[1;33m[!]\033[0m %s\n' "$1"; }

# 1. Ghostty
if [ -d "/Applications/Ghostty.app" ] || command -v ghostty >/dev/null 2>&1; then
  info "Ghostty already installed."
else
  if command -v brew >/dev/null 2>&1; then
    info "Installing Ghostty via Homebrew..."
    brew install --cask ghostty
  else
    warn "Ghostty not found and Homebrew unavailable. Install it: https://ghostty.org/download"
  fi
fi

# 2. oh-my-zsh
if [ -d "$HOME/.oh-my-zsh" ]; then
  info "oh-my-zsh already installed."
else
  info "Installing oh-my-zsh..."
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

# 3. Powerlevel10k
if [ -d "$OMZ_CUSTOM/themes/powerlevel10k" ]; then
  info "Powerlevel10k already installed."
else
  info "Installing Powerlevel10k..."
  git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$OMZ_CUSTOM/themes/powerlevel10k"
fi

# 4. Deploy dotfiles (with backup)
deploy() {
  local src="$1" dest="$2"
  mkdir -p "$(dirname "$dest")"
  if [ -e "$dest" ] && ! cmp -s "$src" "$dest"; then
    warn "Backing up existing $dest -> $dest.bak-$STAMP"
    cp "$dest" "$dest.bak-$STAMP"
  fi
  cp "$src" "$dest"
  info "Installed $dest"
}

deploy "$DOTFILES/.config/ghostty/config" "$HOME/.config/ghostty/config"
deploy "$DOTFILES/.zshrc"                  "$HOME/.zshrc"
deploy "$DOTFILES/.p10k.ghostty.zsh"       "$HOME/.p10k.ghostty.zsh"

info "Done. Run 'exec zsh' and restart Ghostty to see the new look."
