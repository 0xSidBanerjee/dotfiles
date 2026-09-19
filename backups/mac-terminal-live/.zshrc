# ~/.zshrc

# --- Performance ---
ZSH_DISABLE_COMPFIX=true  # Skip slow compfix for faster startup

# --- Environment ---
export PATH="$HOME/.local/bin:/opt/homebrew/bin:/Applications/WezTerm.app/Contents/MacOS:/Users/siddhanta/.lmstudio/bin:$PATH"
export EDITOR='nvim'      # Default editor (modern Vim)
export HISTFILE="$HOME/.zhistory"
export HISTSIZE=10000     # Store 10k history entries
export SAVEHIST=10000     # Save 10k history entries
export STARSHIP_CONFIG="$HOME/.config/starship.toml"
export FZF_DEFAULT_COMMAND='fd --type f --hidden --exclude .git'  # fzf uses fd
export FZF_DEFAULT_OPTS='--height 40% --layout=reverse --border --preview "bat --color=always {}"'

# Catppuccin shell colors (before autosuggestions / syntax highlighting)
source ~/.config/zsh/catppuccin-shell.zsh
source ~/.config/zsh/eza.sh
# GNU coreutils — use GNU versions by default (match Linux behavior)
export PATH="$(brew --prefix)/opt/gnu-sed/libexec/gnubin:$PATH"
export PATH="$(brew --prefix)/opt/gawk/libexec/gnubin:$PATH"
export PATH="$(brew --prefix)/opt/grep/libexec/gnubin:$PATH"
export PATH="$(brew --prefix)/opt/coreutils/libexec/gnubin:$PATH"

# --- Zsh Options ---
setopt AUTO_CD              # Cd by typing directory name
setopt SHARE_HISTORY        # Share history across sessions
setopt HIST_IGNORE_ALL_DUPS # Ignore all duplicates
setopt HIST_REDUCE_BLANKS   # Trim whitespace
setopt HIST_EXPIRE_DUPS_FIRST  # Expire duplicates first
setopt HIST_VERIFY          # Verify history expansion
setopt EXTENDED_GLOB        # Advanced globbing

# --- Plugins ---
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source /opt/homebrew/share/zsh-history-substring-search/zsh-history-substring-search.zsh
[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh  # fzf for fuzzy finding

# --- Starship Prompt ---
eval "$(starship init zsh)"

# --- Aliases ---
# ls/ll/la/lt/lg/lr — defined in ~/.config/eza/eza.sh
alias cat='bat'                     # Syntax-highlighted cat
alias grep='rg'                     # Fast grep
alias find='fd'                     # Fast find
alias vi='nvim'                    # Neovim
#alias vi ='vim'
alias ngit='GIT_SSL_NO_VERIFY=true git'  # Your git alias
alias shazam='export $(xargs < .env)'    # Your env loader
alias gradlerun='./gradlew bootRun'      # Your Gradle alias
alias dkr='docker'                  # Docker shortcut
alias dc='docker compose'           # Docker Compose
alias k='kubectl'                   # Kubernetes

# --- Keybindings ---
bindkey '^[[A' history-substring-search-up    # Fish-like history search
bindkey '^[[B' history-substring-search-down
bindkey '^P'   history-substring-search-up
bindkey '^N'   history-substring-search-down
bindkey -r "^T"
# bindkey '^T'   fzf-file-widget                # fzf files
bindkey '^R'   fzf-history-widget             # fzf history
bindkey '^E'   edit-command-line             # Edit command in $EDITOR


# --- Functions ---
# Quick Git status
gs() {
  git status -sb && git diff --stat
}

# Fuzzy cd with fzf
fcd() {
  local dir
  dir=$(fd --type d --hidden --exclude .git | fzf --preview 'eza --tree --icons {}') && cd "$dir"
}

# --- Completions ---
autoload -Uz compinit && compinit -C  # Fast compinit
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Z}'  # Case-insensitive
zstyle ':completion:*' menu select                   # Interactive menu

# --- Initialize Tools ---
eval "$(zoxide init zsh)"  # Smarter cd

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/opt/anaconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/opt/anaconda3/etc/profile.d/conda.sh" ]; then
        . "/opt/anaconda3/etc/profile.d/conda.sh"
    else
        export PATH="/opt/anaconda3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<


# Added by Antigravity
export PATH="/Users/siddhanta/.antigravity/antigravity/bin:$PATH"

# >>> grok installer >>>
export PATH="$HOME/.grok/bin:$PATH"
fpath=(~/.grok/completions/zsh $fpath)
autoload -Uz compinit && compinit -C
# <<< grok installer <<<

# Added by Antigravity IDE
export PATH="/Users/siddhanta/.antigravity-ide/antigravity-ide/bin:$PATH"
