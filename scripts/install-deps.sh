#!/usr/bin/env bash
# Install terminal tool dependencies via Homebrew
set -euo pipefail

packages=(chafa poppler)
casks=(font-cascadia-mono-nf)

for pkg in "${packages[@]}"; do
  if brew list "$pkg" &>/dev/null; then
    echo "✓ $pkg already installed"
  else
    echo "Installing $pkg..."
    brew install "$pkg"
  fi
done

for cask in "${casks[@]}"; do
  if brew list --cask "$cask" &>/dev/null; then
    echo "✓ $cask already installed"
  else
    echo "Installing $cask..."
    brew install --cask "$cask"
  fi
done

chmod +x "$HOME/.config/lf/preview" "$HOME/.config/lf/cleaner"
echo "Done. Restart Ghostty and run: source ~/.zshrc"
