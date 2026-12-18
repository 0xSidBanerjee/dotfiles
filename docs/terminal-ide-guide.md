# Terminal IDE guide (Ghostty + zsh + Neovim + Go)

Your “IDE” is several layers. Learn them in this order: **Ghostty → shell → Neovim → Go tools**.

---

## 1. The big picture

```
┌─────────────────────────────────────────────────────────────┐
│  Ghostty (terminal app)                                      │
│  ┌─────────────────────────────────────────────────────────┐ │
│  │  zsh + Starship prompt                                   │ │
│  │  You type: cd, nvim, go, yazi, git …                      │ │
│  │  ┌──────────────────────┬──────────────────────────────┐ │ │
│  │  │  Neovim (editor)      │  :terminal / go run split    │ │ │
│  │  │  Go + LSP + debug     │  (after Space+gr)            │ │ │
│  │  └──────────────────────┴──────────────────────────────┘ │ │
│  └─────────────────────────────────────────────────────────┘ │
└─────────────────────────────────────────────────────────────┘
Browser (go.dev docs)     ← side by side, not inside the terminal
```

**Daily learning layout**

1. Browser: go.dev documentation  
2. Ghostty tab: `nvim ~/Documents/go-learn`  
3. Optional second Ghostty tab: notes or `yazi` / `lf` for files  

---

## 2. Ghostty (terminal window)

| Keys | Action |
|------|--------|
| `Ctrl+T` | New tab |
| `Ctrl+Tab` / `Ctrl+Shift+Tab` | Next / previous tab |
| `Ctrl+D` | Close tab |
| `Ctrl+Shift+\|` | Split vertical (pane right) |
| `Ctrl+Shift+-` | Split horizontal (pane below) |
| `Ctrl+Shift+H/J/K/L` | Move focus between panes |
| `Option` | Acts as **Alt** (for Neovim `M-` keys if you add any) |

Theme: **Catppuccin Mocha** (matches Neovim).

---

## 3. Shell (zsh) — before opening Neovim

**Leader concept:** In Neovim, leader = **Space**. In the shell, there is no leader — use aliases and `Ctrl` shortcuts.

| Keys / command | Action |
|----------------|--------|
| `Ctrl+R` | Fuzzy search command history (fzf) |
| `↑` / `↓` or `Ctrl+P` / `Ctrl+N` | History by substring |
| `Ctrl+E` | Edit current command line in `$EDITOR` (nvim) |
| Type path + Enter | `AUTO_CD` — cd without typing `cd` |
| `ls` / `ll` / `la` | Long listing (eza, icons, git) |
| `lt` | Tree view |
| `cat file` | Actually **bat** (highlighted) |
| `vi` or `nvim` | Editor |
| `gs` | Git status + diff stat |
| `fcd` | Fuzzy cd into directory (fzf + fd) |

**Start a coding session**

```bash
cd ~/Documents/go-learn
nvim .
```

Or: `nvim ~/Documents/go-learn/topics/01-getting-started/001_hello/main.go`

**Prompt (Starship):** Shows path, git branch, `󰍤4`-style icons = modified/untracked files in that repo (not errors).

---

## 4. Neovim — mental model

Three modes you care about:

| Mode | You use it to… | Enter | Exit |
|------|----------------|-------|------|
| **Normal** | move, run commands, save | `Esc` | — |
| **Insert** | type code | `i`, `a`, `o` | `Esc` |
| **Command** | `:w`, `:q`, `:e file` | `:` | Enter |

**Golden rule:** Stuck? `Esc` `Esc`. Then `Space` and wait for **which-key**.

### Discover keybindings (most important)

| Keys | Action |
|------|--------|
| **Space** (pause) | Global which-key menu |
| **Space + `?`** | Keymaps for **this buffer** |

---

## 5. Neovim — your configured keys

**Leader = Space**

### Files & navigation

| Keys | Action |
|------|--------|
| Space + `w` | Save |
| Space + `q` | Quit window |
| Space + `ff` | Find files (telescope) |
| Space + `fg` | Search text in project (live grep) |
| Space + `fb` | List open buffers |
| Space + `fh` | Help tags |
| `:e path` | Open file |
| `Ctrl+H/J/K/L` | Move between splits |

### Go workflow

| Keys | Action |
|------|--------|
| Space + `gr` | **Run** current `.go` file (terminal split) |
| Space + `gt` | **Test** package (`go test -v ./...`) |
| Space + `gb` | **Build** package |
| Space + `f` | Format buffer (also format-on-save) |
| `K` | Hover documentation (gopls) |
| `gd` | Go to definition |
| `gr` | References (LSP — normal mode, no leader) |
| `]d` / `[d` | Next / prev diagnostic |
| Space + `dd` | Diagnostic float |
| Space + `rn` | Rename symbol |
| Space + `ca` | Code action |

### Debug (Delve)

| Keys | Action |
|------|--------|
| `F9` | Toggle breakpoint |
| `F5` | Start / continue |
| `F10` / `F11` / `F12` | Step over / into / out |
| Space + `db` | Toggle breakpoint |
| Space + `dc` | Continue |
| Space + `du` | Toggle debug UI |

### Admin

| Keys | Action |
|------|--------|
| Space + `cm` | Mason (install LSP tools) |
| `:Lazy` | Plugin manager |
| `:checkhealth vim.lsp` | LSP status |

---

## 6. Go-learn workspace

| Path | Purpose |
|------|---------|
| `topics/…/NNN_name/main.go` | **Permanent exercises** — never overwrite old numbers |
| `playground/scratch.go` | Only scratchpad — OK to wipe |
| `PROGRESS.md` | Check off finished exercises |

Add new lesson = **new folder** `003_something/main.go`, not editing `001` in place.

---

## 7. Optional terminal file managers

| Tool | Start | Notes |
|------|-------|--------|
| **yazi** | `yazi` | Modern, themed (Catppuccin in `~/.config/yazi`) |
| **lf** | `lf` | Vim-like keys; preview with `i` |

In **lf**, many keys mirror vim (`h/j/k/l`, etc.). Quit: `q`.

---

## 8. Suggested first-hour drill

**Shell (5 min)**  
`cd go-learn` → `ll` → `Ctrl+R` → `nvim .`

**Neovim (10 min)**  
`Space` → explore menu → `Space ff` → open `001_hello/main.go`  
`Esc` → `h/j/k/l` → `i` type → `Esc` → `:w`

**Go (15 min)**  
Edit `main.go` → `Space gr` → see output in split  
`K` on `Println` → read hover  
Break something → see diagnostic → `]d`

**Vim (10 min)**  
`dd` `o` `u` `.` `w` `b` `ci(`  

**Debug (10 min, later today)**  
`F9` on a line → `F5` → `F10`

---

## 9. More reference

- Vim basics: [neovim-go-vim-essentials.md](./neovim-go-vim-essentials.md)  
- Afternoon checklist: [neovim-go-afternoon-start.md](./neovim-go-afternoon-start.md)  
- Design / plugins: [neovim-go-learning-design.md](./neovim-go-learning-design.md)  

Open this file anytime: `:e ~/Documents/dotfiles/docs/terminal-ide-guide.md`
