# Vim essentials for coding (Go + Neovim)

Learn these in order. You don’t need more than this for the first few weeks.

## Modes

| Mode | Purpose | How to enter | How to leave |
|------|---------|--------------|--------------|
| Normal | move, delete, yank, run commands | `Esc` | — |
| Insert | type text | `i`, `a`, `o`, `A` | `Esc` |
| Visual | select text | `v` (char), `V` (line) | `Esc` |
| Command | `:` commands | `:` | `Enter` or `Esc` |

**Rule:** When in doubt, press `Esc` twice, then continue.

## Survival insert keys

| Key | Meaning |
|-----|---------|
| `i` | insert before cursor |
| `a` | insert after cursor |
| `o` | new line below, insert |
| `O` | new line above, insert |
| `A` | insert at end of line |
| `I` | insert at first non-blank |

## Move (Normal mode)

| Key | Meaning |
|-----|---------|
| `h j k l` | left / down / up / right |
| `w` / `b` | next / prev word |
| `0` / `$` | start / end of line |
| `gg` / `G` | top / bottom of file |
| `{` / `}` | prev / next paragraph (blank line blocks) |
| `%` | matching bracket |
| `Ctrl+d` / `Ctrl+u` | half page down / up |
| `:10` / `:10,20` | go to line 10 / lines 10–20 |

## Edit text

| Key | Meaning |
|-----|---------|
| `x` | delete char |
| `dd` | delete line |
| `D` | delete to end of line |
| `dw` | delete word |
| `cc` | change whole line (delete + insert) |
| `ci"` / `ci(` / `ci{` | change inside quotes/parens/braces |
| `di"` | delete inside quotes |
| `.` | **repeat last change** (powerful) |
| `u` | undo |
| `Ctrl+r` | redo |

## Copy / paste

| Key | Meaning |
|-----|---------|
| `yy` | yank (copy) line |
| `yw` | yank word |
| `p` | paste after cursor / below line |
| `P` | paste before |

## Files & buffers

| Command / key | Meaning |
|---------------|---------|
| `:w` | save |
| `:q` | quit |
| `:wq` or `ZZ` | save and quit |
| `:q!` | quit without saving |
| `:e path/to/file.go` | open file |
| `:bn` / `:bp` | next / prev buffer |
| `:bd` | close buffer |

## Search & replace

| Key / cmd | Meaning |
|-----------|---------|
| `/pattern` | search forward |
| `n` / `N` | next / prev match |
| `*` | search word under cursor |
| `:%s/old/new/g` | replace all in file |
| `:%s/old/new/gc` | replace with confirm |

## Splits (docs in browser; code in nvim — still useful)

| Command | Meaning |
|---------|---------|
| `:split` | horizontal split |
| `:vsplit` | vertical split |
| `Ctrl+w w` | cycle windows |
| `Ctrl+w h/j/k/l` | move to window |
| `:only` | close other windows |

## Terminal inside Neovim (optional)

| Command | Meaning |
|---------|---------|
| `:term` | open terminal split |
| `Ctrl+\ Ctrl+n` | leave terminal mode to Normal |

Use `<leader>r` / `<leader>t` (from our config) instead of retyping `go run` when possible.

## C (gcc + clangd)

| Action | How |
|--------|-----|
| Errors in buffer | `clangd` (same as Go: `]d` / `[d`, signs) |
| Docs for symbol | `K` (hover) |
| Format file | `<leader>f` or save (format-on-save) |
| Build | `<leader>cb` (gcc → `filename.out` next to `.c`) |
| Run | `<leader>cr` (build + run in terminal split) |
| Debug | `<F9>` breakpoint, `<F5>` or `<leader>dc` (gcc `-g` then CodeLLDB) |

Multi-file projects: add a `compile_commands.json` or `compile_flags.txt` in the project root so `clangd` matches your real gcc flags.

## Go-specific habits in Neovim

| Action | How (with our setup) |
|--------|----------------------|
| See error | Red/virtual text from `gopls`; jump with `]d` / `[d` |
| Docs for symbol | `K` (hover) |
| Jump to definition | `gd` |
| Back from definition | `Ctrl+o` |
| Rename symbol | `grn` (when configured) or LSP menu |
| Format file | `<leader>f` or save (format-on-save) |
| Run file | `<leader>r` |
| Test package | `<leader>t` |

## Debugging (when DAP is enabled)

| Key | Meaning |
|-----|---------|
| `F9` | toggle breakpoint (typical mapping) |
| `F5` | start / continue |
| `F10` | step over |
| `F11` | step into |
| `F12` | step out |

## “Coding like a breeze” mini-drills (5 min/day)

1. **No arrow keys** in Normal mode — use `h/j/k/l`, `w`, `b`.
2. **`ci(`** on a function call — change arguments without hunting with mouse.
3. **`dd` + `o`** — replace a line quickly.
4. **`.`** — repeat the last insert change on another line.
5. **`:w`** muscle memory after every small working step.

## What-key

Press **`<leader>` (Space)** and wait — a popup lists mappings. Use this instead of memorizing everything day one.
