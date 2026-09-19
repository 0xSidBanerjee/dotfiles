# macOS Terminal — Live Snapshot

**This directory is a point-in-time backup of the terminal configs actually running on this Mac.**

It is **not** the source of truth for deployment. Editable dotfiles live under [`config/terminal/`](../config/terminal/).

| | `backups/mac-terminal-live/` | `config/terminal/` |
|---|---|---|
| Purpose | Snapshot of what's on disk right now | Managed configs to deploy |
| Edit here? | No — restore reference only | Yes — then run `scripts/deploy.sh` |

## Contents

| Path | Live location |
|------|---------------|
| `.zshrc` | `~/.zshrc` |
| `ghostty/config` | `~/.config/ghostty/config` |
| `starship.toml` | `~/.config/starship.toml` |
| `zsh/` | `~/.config/zsh/` |
| `eza/` | `~/.config/eza/` |
| `yazi/theme.toml` | `~/.config/yazi/theme.toml` |
| `lf/` | `~/.config/lf/` |

## Snapshot

- **Date:** 2025-09-19
- **Theme:** Catppuccin Mocha (ported from sway-dotfiles Gruvbox setup)
- **Ghostty blur:** `background-opacity = 0.7`, `background-blur-radius = 20` (preserved from original Mac config)
