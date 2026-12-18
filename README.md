# macOS Dotfiles (terminal + Neovim)

Catppuccin Mocha terminal setup ported from [sway-dotfiles](https://github.com/0xSidBanerjee/sway-dotfiles) (Gruvbox on Fedora).

## Layout

```
config/terminal/              ← terminal configs (deploy from here)
config/neovim/                ← Neovim (lazy.nvim, Go IDE lite)
backups/mac-terminal-live/    ← snapshot of terminal configs on this Mac
backups/mac-neovim-live/      ← old packer config snapshot
scripts/                      ← deploy & install helpers
docs/                         ← Neovim/Go learning design + Vim cheat sheet
```

Go exercises live outside this repo: **`~/Documents/go-learn`**

## Components

| Tool | Config path |
|------|-------------|
| Ghostty | `config/terminal/ghostty/config` |
| Starship | `config/terminal/starship.toml` |
| zsh | `config/terminal/zsh/` |
| eza | `config/terminal/eza/eza.sh` |
| Yazi | `config/terminal/yazi/theme.toml` |
| lf | `config/terminal/lf/` |
| Neovim | `config/neovim/` |

## Neovim + Go

```bash
bash scripts/deploy-neovim.sh      # symlink ~/.config/nvim → config/neovim
bash scripts/bootstrap-go-learn.sh
nvim ~/Documents/go-learn        # first launch: Lazy installs plugins
:Mason                           # gopls, gofumpt, delve
```

Cheat sheet: [docs/neovim-go-vim-essentials.md](docs/neovim-go-vim-essentials.md)

**Fedora:** same config and theme — run `bash scripts/fedora-setup.sh` ([docs/fedora-neovim-setup.md](docs/fedora-neovim-setup.md))

## Deploy (terminal)

```bash
bash scripts/deploy.sh      # copy configs to ~/.config/
bash scripts/install-deps.sh # chafa, poppler, JetBrains Mono font (Fedora: scripts/fedora-setup.sh)
source ~/.zshrc
```

Restart Ghostty after deploying.

Ghostty blur settings (`background-opacity = 0.8`, `background-blur-radius = 20`) are preserved automatically on deploy.

## Shell setup

Add to `~/.zshrc` (before zsh-autosuggestions):

```zsh
export STARSHIP_CONFIG="$HOME/.config/starship.toml"
source ~/.config/zsh/catppuccin-shell.zsh
source ~/.config/zsh/eza.sh
```
