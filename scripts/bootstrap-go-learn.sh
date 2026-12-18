#!/usr/bin/env bash
set -euo pipefail

ROOT="${GO_LEARN_ROOT:-$HOME/Documents/go-learn}"

mkdir -p "$ROOT"/{topics/01-getting-started,journal,playground,cmd}
mkdir -p "$ROOT/topics/01-getting-started/001_hello"
mkdir -p "$ROOT/topics/01-getting-started/002_variables"

GO_BIN=""
for candidate in /opt/homebrew/bin/go /usr/local/go/bin/go; do
  if [[ -x $candidate ]] && "$candidate" version &>/dev/null; then
    GO_BIN="$candidate"
    break
  fi
done

if [[ ! -f $ROOT/go.mod ]]; then
  if [[ -n $GO_BIN ]]; then
    (cd "$ROOT" && "$GO_BIN" mod init go-learn)
  else
    cat > "$ROOT/go.mod" << 'EOF'
module go-learn

go 1.23
EOF
    echo "Warning: working go not found — wrote minimal go.mod by hand. Install: brew install go"
  fi
fi

if [[ ! -f $ROOT/README.md ]]; then
  cat > "$ROOT/README.md" << 'EOF'
# go-learn

Personal Go learning workspace. **Do not overwrite old exercises** — add a new folder/file instead.

## Rules

1. One exercise per folder: `topics/NN-name/NNN_topic/main.go`
2. Only `playground/scratch.go` is for erase-and-retry experiments
3. Tick items in `PROGRESS.md` when done
4. Open in Neovim: `nvim ~/Documents/go-learn`

## Neovim (Go)

| Key | Action |
|-----|--------|
| Space + `?` | Keymap help |
| Space + `ff` | Find files |
| Space + `gr` | Run current `.go` file |
| Space + `gt` | `go test` in package |
| Space + `f` | Format |
| `K` | Hover docs |
| `gd` | Go to definition |
| F5 / F9 | Debug continue / breakpoint |

Full cheat sheet: dotfiles `docs/neovim-go-vim-essentials.md`
EOF
fi

if [[ ! -f $ROOT/PROGRESS.md ]]; then
  cat > "$ROOT/PROGRESS.md" << 'EOF'
# Progress

- [ ] topics/01-getting-started/001_hello/main.go
- [ ] topics/01-getting-started/002_variables/main.go
EOF
fi

if [[ ! -f $ROOT/topics/01-getting-started/README.md ]]; then
  cat > "$ROOT/topics/01-getting-started/README.md" << 'EOF'
# 01 — Getting started

Follow [Tutorial: Get started](https://go.dev/doc/tutorial/getting-started) on go.dev.

Work in order: `001_hello`, then `002_variables`, then add `003_…` as new folders.
EOF
fi

if [[ ! -f $ROOT/topics/01-getting-started/001_hello/main.go ]]; then
  cat > "$ROOT/topics/01-getting-started/001_hello/main.go" << 'EOF'
package main

import "fmt"

func main() {
	fmt.Println("hello, go-learn")
}
EOF
fi

if [[ ! -f $ROOT/topics/01-getting-started/002_variables/main.go ]]; then
  cat > "$ROOT/topics/01-getting-started/002_variables/main.go" << 'EOF'
package main

import "fmt"

func main() {
	var name string = "Go"
	age := 15 // years since 2009 — change me while learning
	fmt.Println(name, age)
}
EOF
fi

if [[ ! -f $ROOT/playground/scratch.go ]]; then
  cat > "$ROOT/playground/scratch.go" << 'EOF'
package main

// Scratch only — OK to delete and rewrite.
func main() {}
EOF
fi

echo "Go learn workspace ready at $ROOT"
echo "  nvim $ROOT"
