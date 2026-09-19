# macOS Terminal Dotfiles

Catppuccin Mocha terminal setup ported from [sway-dotfiles](https://github.com/0xSidBanerjee/sway-dotfiles) (Gruvbox on Fedora).

## Layout

```
config/terminal/              ← editable source configs (deploy from here)
backups/mac-terminal-live/    ← snapshot of what's running on this Mac (read-only reference)
scripts/                      ← deploy & install helpers
```

## Components

| Tool | Config path |
|------|-------------|
| Ghostty | `config/terminal/ghostty/config` |
| Starship | `config/terminal/starship.toml` |
| zsh | `config/terminal/zsh/` |
| eza | `config/terminal/eza/eza.sh` |
| Yazi | `config/terminal/yazi/theme.toml` |
| lf | `config/terminal/lf/` |

## Deploy

```bash
bash scripts/deploy.sh      # copy configs to ~/.config/
bash scripts/install-deps.sh # chafa, poppler, Cascadia Mono NF font
source ~/.zshrc
```

Restart Ghostty after deploying.

Ghostty blur settings (`background-opacity = 0.7`, `background-blur-radius = 20`) are preserved automatically on deploy.

## Shell setup

Add to `~/.zshrc` (before zsh-autosuggestions):

```zsh
export STARSHIP_CONFIG="$HOME/.config/starship.toml"
source ~/.config/zsh/catppuccin-shell.zsh
source ~/.config/zsh/eza.sh
```
