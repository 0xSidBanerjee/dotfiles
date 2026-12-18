#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC="$DOTFILES/config/neovim"
DEST="$HOME/.config/nvim"
BACKUP="$DOTFILES/backups/mac-neovim-live/nvim"

if [[ -L $DEST ]]; then
  rm "$DEST"
elif [[ -d $DEST ]]; then
  echo "Removing old live config (snapshot kept in backups/mac-neovim-live/)"
  rm -rf "$DEST"
fi

ln -sf "$SRC" "$DEST"
echo "Linked $DEST -> $SRC"

if [[ -f $HOME/.vimrc ]] && ! grep -q "Use Neovim" "$HOME/.vimrc" 2>/dev/null; then
  cp "$HOME/.vimrc" "$DOTFILES/backups/mac-neovim-live/.vimrc.bak.$(date +%Y%m%d)" 2>/dev/null || true
fi
cat > "$HOME/.vimrc" << 'EOF'
" Neovim config lives in ~/.config/nvim (dotfiles/config/neovim)
set nocompatible
EOF

echo ""
echo "Next steps:"
echo "  1. nvim   (first launch installs plugins via lazy.nvim)"
echo "  2. :Mason  (confirm gopls, gofumpt, delve installed)"
echo "  3. bash scripts/bootstrap-go-learn.sh"
echo "  4. nvim ~/Documents/go-learn"
