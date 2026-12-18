# Neovim Go setup on Fedora (Catppuccin Mocha)

Same **Go IDE lite** config as macOS (`config/neovim/`): lazy.nvim, gopls, format-on-save, telescope, which-key, Delve/DAP.

**Theme:** Catppuccin Mocha, same as macOS.

---

## 1. Prerequisites (Fedora)

```bash
sudo dnf install -y neovim git go gcc gcc-c++ make
# optional: golangci-lint, delve if Mason fails
sudo dnf install -y golangci-lint delve
```

Neovim **0.11+** required (Fedora 40+ usually ships a recent build). Check: `nvim --version`.

---

## 2. Install dotfiles

Clone or pull your dotfiles repo (same repo as Mac):

```bash
git clone git@github.com:0xSidBanerjee/dotfiles.git ~/Documents/dotfiles
# or your path, e.g. ~/Documents/sway/dotfiles
```

---

## 3. Deploy Neovim (symlink)

```bash
bash ~/Documents/dotfiles/scripts/deploy-neovim.sh
```

This links `~/.config/nvim` → `config/neovim`.

First launch:

```bash
nvim
# wait for lazy.nvim to install plugins
:Mason
# ensure: gopls, gofumpt, goimports, delve
```

---

## 4. Theme

Catppuccin Mocha on both Mac and Fedora (Neovim, Ghostty, Starship, zsh, eza, yazi, lf).
Gruvbox is still available as an opt-in: `export NVIM_THEME=gruvbox`.

---

## 5. Everything at once

```bash
bash ~/Documents/dotfiles/scripts/fedora-setup.sh
```

Installs packages + JetBrains Mono, deploys Ghostty/Starship/zsh/eza/yazi/lf and links Neovim.

---

## 6. Go workspace

Same layout as Mac — sync via git or copy:

```bash
bash ~/Documents/dotfiles/scripts/bootstrap-go-learn.sh
# or clone/sync ~/Documents/go-learn
nvim ~/Documents/go-learn
```

---

## 7. Verify

```vim
:checkhealth vim.lsp
:echo $NVIM_THEME
```

Open a `.go` file → gopls attaches → `K` hover, `gd` definition, Space+`gr` run.

---

## 8. One repo, two machines

| What | Same everywhere |
|------|-----------------|
| `config/neovim/` | Yes — single source |
| Plugins & keymaps | Yes |
| Colorscheme | Catppuccin Mocha everywhere |
| `go-learn` | Same structure; use git to sync progress |

Push dotfiles from Mac; on Fedora `git pull` + `:Lazy sync` if plugins changed.
