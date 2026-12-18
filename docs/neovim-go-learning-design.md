# Neovim + Go Learning Setup — Design Spec

**Status:** Implemented — live config via symlink to `config/neovim/`.  
**Date:** 2025-09-19  
**Context:** Replace legacy packer/telescope-only config; optimize for learning Go with docs open beside the editor, minimal startup time, and a workspace that preserves progress.

---

## Goals

| Goal | How we satisfy it |
|------|-------------------|
| Learn Go by doing | Dedicated `go-learn` tree; one file per exercise |
| Learn Vim gradually | `which-key`, small curated keymap set, cheat sheet in repo |
| Fast Neovim | `lazy.nvim` + lazy-load; ~8–10 plugins total |
| Lint / format / LSP | `gopls` + format on save (`gofumpt` or `goimports`) |
| Run & test in editor | Keymaps: run file, test package |
| Debug Go | `nvim-dap` + `nvim-dap-go` + `delve` (Mason-installed) |
| Never lose progress | Numbered exercises; separate `playground/` for scratch |
| Old config | Retained in `backups/mac-neovim-live/`; live config replaced cleanly |

---

## Non-goals (keep it light)

- No AI plugins, no Copilot, no heavy UI (no neo-tree required day one)
- No JavaScript/TS/Python LSP until you ask
- No custom statusline beyond a simple one (or none)
- No vim tutor automation inside Neovim (use docs + exercises instead)

---

## Approach options

### A — Minimal “Go IDE lite” (recommended)

- **Plugin manager:** `lazy.nvim`
- **Go:** Mason installs `gopls`, `gofumpt`, `delve`; `lspconfig` + `conform.nvim` + `nvim-dap-go`
- **UX:** `which-key`, `telescope` (find exercises), Catppuccin Mocha
- **Startup:** Most plugins load on event (`LspAttach`, `BufRead *.go`, etc.)

**Pros:** Best balance of features vs speed; matches your terminal theme.  
**Cons:** One afternoon to install tools and learn keymaps.

### B — Even smaller (LSP + format only)

- Same as A but **no DAP** until you finish basics (variables, functions, structs).
- Run with `:terminal` or `<leader>r` shelling out to `go run`.

**Pros:** Fastest to configure and boot.  
**Cons:** Debugging comes later (manual `dlv` in terminal).

### C — Heavy IDE-like

- Adds file tree, auto-completion UI (blink.cmp), git signs, many languages.

**Pros:** Familiar IDE feel.  
**Cons:** Conflicts with “not too heavy”; more to learn at once.

**Recommendation:** **A**, with DAP keymaps documented but optional week-1 disable if overwhelming.

---

## Go learning workspace (separate from dotfiles)

**Recommended root:** `~/Documents/go-learn/`  
(Not inside dotfiles — dotfiles only hold editor config; code lives here.)

```
go-learn/
├── README.md                 # Rules: how to add exercises, naming
├── PROGRESS.md               # Checkbox list of completed files (you maintain)
├── journal/                  # Your own notes (optional .md)
│   └── YYYY-MM-DD-topic.md
├── topics/
│   ├── 01-getting-started/
│   │   ├── README.md         # What you’re trying to learn in this folder
│   │   ├── 001_hello.go
│   │   ├── 002_variables.go
│   │   └── 003_fmt.go
│   ├── 02-flow-control/
│   │   ├── 001_if.go
│   │   └── 002_for.go
│   └── …                     # Align folders with go.dev/doc/tutorial sections
├── cmd/                      # Small runnable programs (multi-file OK)
│   └── guess-game/
│       └── main.go
└── playground/               # ONLY throwaway scratch — OK to wipe
    └── scratch.go
```

### Rules (so progress never “disappears”)

1. **Never reuse a numbered exercise file** for a new lesson — add `004_…go` instead.
2. **`playground/scratch.go`** is the only place for “erase and try again” experiments.
3. **One topic folder per doc section** you’re reading on go.dev (rename folders to match your path).
4. **`PROGRESS.md`** — one line per file: `- [x] topics/01-getting-started/002_variables.go`
5. **Open Neovim at repo root:** `nvim ~/Documents/go-learn` then `:Telescope find_files` or `:e topics/...`

Optional: `go mod init github.com/you/go-learn` at repo root once you need modules (not required for first `.go` files in topic folders if you use `go run` per directory or a single module at root).

---

## Dotfiles layout (Neovim source of truth)

```
dotfiles/
├── backups/mac-neovim-live/     # unchanged snapshot (your old packer config)
├── config/neovim/               # NEW — deploy → ~/.config/nvim
│   ├── init.lua
│   ├── lazy-lock.json           # pinned plugin versions (after first sync)
│   └── lua/
│       ├── config/              # options, autocmds, colorscheme
│       ├── plugins/             # one file per plugin group (lazy specs)
│       ├── lsp/                 # gopls setup, on_attach
│       ├── dap/                 # delve UI + go-specific
│       └── keymaps/             # all maps in one place + which-key groups
├── docs/
│   ├── neovim-go-learning-design.md   # this file
│   └── neovim-go-vim-essentials.md    # cheat sheet (must-know keys)
└── scripts/
    ├── deploy-neovim.sh         # copy/symlink config/neovim → ~/.config/nvim
    └── bootstrap-go-learn.sh    # mkdir tree + README templates
```

**Remove from live system:**

- `~/.config/nvim` packer layout (`plugin/packer_compiled.lua`, old `lua/siddhant/*`)
- `~/.vimrc` can become empty or a one-liner pointing users to Neovim only (`syntax on` is redundant in nvim)

**Deploy:** Symlink preferred for daily use (`~/.config/nvim` → dotfiles), or `deploy-neovim.sh` copy — your choice at implement time.

---

## Plugin list (target ~10)

| Plugin | Role | Load trigger |
|--------|------|--------------|
| `folke/lazy.nvim` | Plugin manager | startup |
| `catppuccin/nvim` | Colors (Mocha) | startup |
| `nvim-lua/plenary.nvim` | Telescope dependency | lazy |
| `nvim-telescope/telescope.nvim` | Find exercise files | `CmdlineEnter` or keymap |
| `folke/which-key.nvim` | Show key hints | startup |
| `williamboman/mason.nvim` | Install LSP/DAP tools | `VeryLazy` |
| `williamboman/mason-lspconfig.nvim` | Bridge Mason ↔ LSP | lazy |
| `neovim/nvim-lspconfig` | `gopls` | `FileType go` |
| `stevearc/conform.nvim` | Format on save | `BufWritePre` |
| `mfussenegger/nvim-lint` | Optional `golangci-lint` | `BufEnter` (optional, can skip v1) |
| `mfussenegger/nvim-dap` | Debug core | keymap |
| `leoluz/nvim-dap-go` | Go debug configs | keymap |
| `rcarriga/nvim-dap-ui` | Debug UI panels | after dap |

**Mason packages (auto or manual):** `gopls`, `gofumpt` (or `goimports`), `delve`.

**Not in v1:** completion plugins (LSP snippet completion from `gopls` alone is enough initially), file tree, git signs.

---

## Tooling on macOS (Homebrew + Go)

Already have: `go`, `nvim`.

Install via Mason inside Neovim (preferred) or brew:

- `gopls`, `delve`, `gofumpt` — Mason
- Ensure `GOPATH`/`GOROOT` sane (`go env`)

---

## Keymaps (defaults to configure)

Leader: **Space** (easy to reach).

| Key | Action |
|-----|--------|
| `<leader>?` | which-key help |
| `<leader>ff` | find files (telescope) |
| `<leader>fg` | live grep in go-learn |
| `<leader>r` | run: `go run` current file (or `main` package dir) |
| `<leader>t` | test: `go test ./...` in current package |
| `<leader>b` | toggle build/test in terminal split |
| `K` | hover docs (LSP) |
| `gd` | go to definition |
| `<leader>f` | format buffer |
| `<leader>d` | line diagnostic |
| `<F5>` | start/continue debug |
| `<F10>` | step over |
| `<F11>` | step into |
| `<F12>` | step out |

Exact maps live in `lua/keymaps/` — this table is the contract.

---

## Daily workflow (docs + Neovim)

1. Split screen: go.dev doc (browser) | Ghostty → `nvim ~/Documents/go-learn`
2. `:e topics/01-getting-started/004_whatever.go` — **new file** for new idea
3. Write code → save → format on save → errors in buffer (`gopls`)
4. `<leader>r` run, `<leader>t` test
5. When debugging a lesson: set breakpoint (`F9` or click sign) → `<F5>`
6. End session: tick `PROGRESS.md`

---

## Vim essentials

See **[neovim-go-vim-essentials.md](./neovim-go-vim-essentials.md)** — must-know motions and insert-mode habits for coding.

---

## Implementation phases (after you approve this spec)

1. Scaffold `~/Documents/go-learn` + README/PROGRESS templates  
2. Replace `config/neovim` with lazy.nvim structure; remove old live config  
3. Mason + gopls + format on save  
4. Run/test keymaps  
5. DAP + delve + document debug workflow  
6. `deploy-neovim.sh`, update dotfiles README  
7. Commit (dotfiles only; `go-learn` can be its own git repo if you want history)

---

## Open choice

**Where should `go-learn` live?**

- **A)** `~/Documents/go-learn` (recommended — visible, backed up with Documents)  
- **B)** `~/go/learn` (next to Go workspace convention)  
- **C)** Other path you specify  

Reply with **A/B/C** and whether you want **approach A or B** (with or without debugging in week one). After that, implementation can start.
