# fzf theme, shared by .zshrc and tmux-sessionizer

# Catppuccin Mocha, laid out like the Omarchy fzf.conf.tpl: one accent colour
# (mauve) for the prompt, pointer, spinner and matches, muted grey for the
# counter, header and border. bg and gutter -1 let the see-through terminal show.
export FZF_DEFAULT_OPTS=" \
--color=dark \
--color=fg:#CDD6F4,bg:-1,hl:#CBA6F7 \
--color=fg+:#CDD6F4,bg+:#313244,hl+:#A6E3A1 \
--color=gutter:-1,border:#6C7086,label:#CDD6F4,header:#6C7086,info:#6C7086 \
--color=prompt:#CBA6F7,pointer:#CBA6F7,marker:#F9E2AF,spinner:#CBA6F7,query:#CDD6F4"

# # Gruber Darker
# export FZF_DEFAULT_OPTS=" \
# --color=bg+:#3c3c3c,bg:#181818,spinner:#ffdd33,hl:#ff4f58 \
# --color=fg:#e4e4ef,header:#ff4f58,info:#ffdd33,pointer:#ffdd33 \
# --color=marker:#ffdd33,fg+:#f4f4ff,prompt:#ffdd33,hl+:#ff4f58 \
# --color=selected-bg:#3c3c3c \
# --color=border:#5f5f5f,label:#e4e4ef"

# # Coding With Sphere Custom Theme
# export FZF_DEFAULT_OPTS=" \
# --color=bg+:#262626,bg:#202020,spinner:#FFFEDB,hl:#C34143 \
# --color=fg:#FEFEFE,header:#C34143,info:#FFFEDB,pointer:#FFFEDB \
# --color=marker:#FFFEDB,fg+:#FEFEFE,prompt:#FFFEDB,hl+:#C34143 \
# --color=selected-bg:#303030 \
# --color=border:#676767,label:#FEFEFE"
