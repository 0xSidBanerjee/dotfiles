#!/usr/bin/env bash
# Deploy terminal dotfiles to ~/.config/
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TERMINAL="$DOTFILES/config/terminal"

echo "Deploying terminal configs from $DOTFILES"

deploy_file() {
  local src="$1"
  local dest="$2"
  mkdir -p "$(dirname "$dest")"
  cp "$src" "$dest"
  echo "  ✓ $dest"
}

deploy_exec() {
  local src="$1"
  local dest="$2"
  mkdir -p "$(dirname "$dest")"
  cp "$src" "$dest"
  chmod +x "$dest"
  echo "  ✓ $dest"
}

sedi() { if [[ "$OSTYPE" == darwin* ]] && ! sed --version >/dev/null 2>&1; then sed -i '' "$@"; else sed -i "$@"; fi; }

# Ghostty — preserve existing blur settings if config already exists
GHOSTTY_DEST="$HOME/.config/ghostty/config"
if [[ -f $GHOSTTY_DEST ]]; then
  blur_radius=$(grep -E '^background-blur-radius' "$GHOSTTY_DEST" | awk -F= '{gsub(/ /,"",$2); print $2}' || true)
  bg_opacity=$(grep -E '^background-opacity' "$GHOSTTY_DEST" | awk -F= '{gsub(/ /,"",$2); print $2}' || true)
fi

deploy_file "$TERMINAL/ghostty/config" "$GHOSTTY_DEST"

if [[ -n ${blur_radius:-} ]]; then
  sedi "s/^background-blur-radius = .*/background-blur-radius = $blur_radius/" "$GHOSTTY_DEST"
fi
if [[ -n ${bg_opacity:-} ]]; then
  sedi "s/^background-opacity = .*/background-opacity = $bg_opacity/" "$GHOSTTY_DEST"
fi

deploy_file "$TERMINAL/starship.toml" "$HOME/.config/starship.toml"
deploy_file "$TERMINAL/zsh/catppuccin-shell.zsh" "$HOME/.config/zsh/catppuccin-shell.zsh"
deploy_file "$TERMINAL/zsh/eza.sh" "$HOME/.config/zsh/eza.sh"
deploy_file "$TERMINAL/eza/eza.sh" "$HOME/.config/eza/eza.sh"
# Portable zshrc: Linux only (your Mac ~/.zshrc has conda/SDK bits; never overwritten)
if [[ "$OSTYPE" != darwin* ]]; then
  [[ -f $HOME/.zshrc && ! -f $HOME/.zshrc.pre-dotfiles ]] && cp "$HOME/.zshrc" "$HOME/.zshrc.pre-dotfiles"
  deploy_file "$TERMINAL/zsh/zshrc" "$HOME/.zshrc"
fi
deploy_file "$TERMINAL/yazi/theme.toml" "$HOME/.config/yazi/theme.toml"

deploy_file "$TERMINAL/lf/lfrc" "$HOME/.config/lf/lfrc"
deploy_file "$TERMINAL/lf/colors" "$HOME/.config/lf/colors"
deploy_file "$TERMINAL/lf/icons" "$HOME/.config/lf/icons"
deploy_exec "$TERMINAL/lf/preview" "$HOME/.config/lf/preview"
deploy_exec "$TERMINAL/lf/cleaner" "$HOME/.config/lf/cleaner"

echo ""
echo "Done. Restart Ghostty and run: source ~/.zshrc"
