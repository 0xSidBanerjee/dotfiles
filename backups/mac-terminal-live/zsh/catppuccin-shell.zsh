# Catppuccin Mocha shell colors — readable on semi-transparent Ghostty

# Autosuggestions (must be set before sourcing zsh-autosuggestions)
typeset -g ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#a6adc8,bold'

# Syntax highlighting
typeset -A ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[default]='none'
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#f38ba8,bold'
ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=#fab387,bold'
ZSH_HIGHLIGHT_STYLES[alias]='fg=#f9e2af,bold'
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#a6e3a1,bold'
ZSH_HIGHLIGHT_STYLES[function]='fg=#89b4fa,bold'
ZSH_HIGHLIGHT_STYLES[command]='fg=#a6e3a1,bold'
ZSH_HIGHLIGHT_STYLES[commandseparator]='none'
ZSH_HIGHLIGHT_STYLES[path]='fg=#89b4fa,underline'
ZSH_HIGHLIGHT_STYLES[path_prefix]='fg=#89b4fa,underline'
ZSH_HIGHLIGHT_STYLES[globbing]='fg=#cba6f7,bold'
ZSH_HIGHLIGHT_STYLES[history-expansion]='fg=#fab387,bold'
ZSH_HIGHLIGHT_STYLES[single-hypo-option]='fg=#6c7086'
ZSH_HIGHLIGHT_STYLES[double-hypo-option]='fg=#6c7086'
ZSH_HIGHLIGHT_STYLES[redirection]='fg=#fab387'
ZSH_HIGHLIGHT_STYLES[comment]='fg=#585b70,bold'
ZSH_HIGHLIGHT_STYLES[numeric-fd]='fg=#f9e2af'
ZSH_HIGHLIGHT_STYLES[arg0]='fg=#cdd6f4'
