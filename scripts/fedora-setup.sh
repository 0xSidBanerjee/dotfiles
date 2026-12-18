#!/usr/bin/env bash
# One-shot Fedora setup: packages, fonts, plugins, then deploy configs + Neovim.
set -euo pipefail
DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

sudo dnf install -y zsh git curl neovim gcc gcc-c++ make go unzip \
  starship eza bat fd-find ripgrep fzf zoxide yazi lf chafa poppler-utils \
  zsh-autosuggestions zsh-syntax-highlighting jetbrains-mono-fonts-all \
  || echo "!! some packages failed — check names with: dnf search <pkg>"

# Ghostty has no official Fedora repo package; use the COPR if missing
if ! command -v ghostty >/dev/null; then
  sudo dnf copr enable -y scottames/ghostty && sudo dnf install -y ghostty \
    || echo "!! install Ghostty manually: https://ghostty.org/docs/install/binary"
fi

# history-substring-search isn't packaged; clone it where zshrc looks
PLUG="$HOME/.local/share/zsh-plugins"
mkdir -p "$PLUG"
[[ -d $PLUG/zsh-history-substring-search ]] || \
  git clone https://github.com/zsh-users/zsh-history-substring-search "$PLUG/zsh-history-substring-search"

fc-cache -f
bash "$DOTFILES/scripts/deploy.sh"
bash "$DOTFILES/scripts/deploy-neovim.sh"

[[ $SHELL == *zsh ]] || chsh -s "$(command -v zsh)"
echo "Done. Log out/in (or run zsh), open Ghostty, then run nvim once to install plugins."
