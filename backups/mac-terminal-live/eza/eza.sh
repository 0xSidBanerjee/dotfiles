# eza — clean long listings, Catppuccin Mocha colors

export EZA_ICON_SPACING=1
export EZA_COLORS="reset:da=38;5;245:gu=38;5;245:ur=38;5;245:di=38;5;114:ln=38;5;141:ex=38;5;113:fi=38;5;252:or=38;5;203:mi=38;5;203"

# Long list: dirs first, git status, size heatmap, relative dates
alias ls='eza -l --header --icons --git --group-directories-first --no-user --time-style=relative --color-scale=size --color-scale-mode=fixed'
alias la='eza -la --header --icons --git --group-directories-first --no-user --time-style=relative --color-scale=size --color-scale-mode=fixed'
alias ll='eza -lh --header --icons --group-directories-first --no-user --time-style=relative --color-scale=size --color-scale-mode=fixed'

# Project view — hides gitignored clutter (node_modules, etc.)
alias lg='eza -l --header --icons --git --group-directories-first --no-user --time-style=relative --color-scale=size --color-scale-mode=fixed --git-ignore'

# Tree overview
alias lt='eza --tree --level=2 --icons --git-ignore --group-directories-first'

# Recently modified first
alias lr='eza -l --header --icons --git --group-directories-first --no-user --time-style=relative --color-scale=age --sort=modified --reverse'
