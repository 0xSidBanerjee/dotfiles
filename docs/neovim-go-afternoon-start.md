# This afternoon — Neovim + Go quick start

## 0. Fix Go on Apple Silicon (one time)

Your shell may still point at Intel Go in `/usr/local/go`. Install arm64 Go:

```bash
brew install go
which go && go version   # should be arm64 /opt/homebrew/bin/go
```

Put Homebrew before `/usr/local/go` in PATH if needed (your `.zshrc` already has `/opt/homebrew/bin` early).

Test:

```bash
cd ~/Documents/go-learn
go run ./topics/01-getting-started/001_hello/main.go
```

---

## 1. First Neovim launch

```bash
nvim ~/Documents/go-learn
```

Wait for **lazy.nvim** to finish installing (first run only). Then:

```vim
:Mason
```

Confirm **gopls**, **gofumpt**, **goimports**, **delve** show installed (i on any missing).

---

## 2. Open your first exercise

```vim
:e topics/01-getting-started/001_hello/main.go
```

Or `Space` then `ff` → type `001_hello`.

---

## 3. Keymaps to drill today

| Key | Do this |
|-----|---------|
| `Space` + wait | which-key menu — your cheat sheet |
| `Space` + `gr` | run file (terminal split) |
| `Space` + `f` | format |
| `K` | hover (stdlib docs) |
| `gd` | jump to definition (try on `fmt.Println`) |
| `Esc` | back to Normal mode |
| `:w` | save |

Vim motion drill (Normal mode): `h j k l`, `w`, `b`, `dd`, `o`, `u`.

Full list: [neovim-go-vim-essentials.md](./neovim-go-vim-essentials.md)

---

## 4. Learning loop (no AI, no videos)

1. Read one section on [go.dev/doc](https://go.dev/doc/)
2. Add **`topics/01-getting-started/003_whatever/main.go`** — new folder, never overwrite `001`
3. Code → `:w` → `Space` + `gr`
4. Fix red squiggles (gopls); `Space` + `dd` for error details
5. Check off `~/Documents/go-learn/PROGRESS.md`

Scratch experiments only in `playground/scratch.go`.

---

## 5. Debugging (when ready)

1. Open a `main.go` with a bug or `fmt.Println` you want to inspect
2. `F9` on a line → breakpoint
3. `F5` → start (Delve)
4. `F10` / `F11` step
5. `Space` + `du` toggle debug UI

Requires **delve** in Mason.

---

## 6. If something breaks

```vim
:Lazy sync
:Mason
:checkhealth vim.lsp
```

Old config backup: `~/Documents/dotfiles/backups/mac-neovim-live/`
