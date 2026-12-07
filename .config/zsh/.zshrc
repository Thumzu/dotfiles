# Aliases

# Git
alias gs="git status"
alias ga="git add"
alias gall="git add -A"
alias gc="git commit"
alias gcm="git commit -m"
alias gp="git push"
alias gt="git tag"
alias gb="git branch"
alias gco="git checkout"
alias gm="git merge"
alias gr="git rebase"

# Yadm
alias ys="yadm status"
alias ya="yadm add"
alias yall="yadm add -u"
alias yc="yadm commit"
alias ycm="yadm commit -m"
alias yp="yadm push"

# Editing
alias v="nvim"
alias vim="nvim"

alias eZ="nvim $HOME/zsh/.zshrc"
alias Z="source $HOME/.config/zsh/.zshrc"

# Tmux
alias tmk="tmux kill-server"
alias tms="tmux-sessionizer"
alias tma="tmux attach"

# Yazi
alias y="yazi"

### Beam Cursor
###############
fix_cursor() {
    echo -ne '\e[5 q'
}
precmd_functions+=(fix_cursor)

### vicmd
#########

# Insert mode = beam, Command mode = underline
function zle-keymap-select {
  if [[ $KEYMAP == vicmd ]]; then
    echo -ne '\e[4 q'
  else
    echo -ne '\e[6 q'
  fi
}
zle -N zle-keymap-select

# Ensure cursor shape is restored at startup
echo -ne '\e[6 q'

#Functions

cce() { local file; file=$(fd . $HOME/.config/ --type f --type symlink --follow -H -d 2 | fzf) && $EDITOR $file; unset file ; }
ce() { local file; file=$(yadm list -a | sed "s|^|$HOME\/|" | fzf) && $EDITOR $file; unset file ; }

vp() {
    local project_root
    if project_root=$(git rev-parse --show-toplevel 2>/dev/null); then
        project_root=$(echo "$project_root" | sed "s;$HOME;~;")
    else
        project_root=$(pwd | sed "s;$HOME;~;")
    fi
    $EDITOR "+NeovimProjectLoad ${project_root}"
    unset project_root
}

# Homebrew
export PATH=/opt/homebrew/bin:$PATH

# Minecraft
alias java="/Users/hamzahmad/Library/Application\ Support/minecraft/runtime/java-runtime-delta/mac-os-arm64/java-runtime-delta/jre.bundle/Contents/Home/bin/java -jar"

# Plugins
source ~/.config/zsh/plugins/fast-syntax-highlighting/fast-syntax-highlighting.plugin.zsh

# Java
# alias java="/opt/homebrew/opt/openjdk@24/bin/java"
# alias javac="/opt/homebrew/opt/openjdk@24/bin/javac"

# Eza
alias ls="eza --color=always --group-directories-first --icons"
alias l="eza -al --color=always --group-directories-first --icons"
alias la="eza -a --color=always --group-directories-first --icons"

# Catppuccin Mocha (bg and gutter -1 let the see-through terminal show, as on Omarchy)
export FZF_DEFAULT_OPTS=" \
--color=bg+:#313244,bg:-1,gutter:-1,spinner:#F5E0DC,hl:#F38BA8 \
--color=fg:#CDD6F4,header:#F38BA8,info:#CBA6F7,pointer:#F5E0DC \
--color=marker:#B4BEFE,fg+:#CDD6F4,prompt:#CBA6F7,hl+:#F38BA8 \
--color=selected-bg:#45475A \
--color=border:#6C7086,label:#CDD6F4"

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

# Starship
export STARSHIP_CONFIG=~/.config/starship/starship.toml
eval "$(starship init zsh)"

# >>> conda initialize >>>
# !! Contents within this block are managed by 'conda init' !!
__conda_setup="$('/opt/miniconda3/bin/conda' 'shell.zsh' 'hook' 2> /dev/null)"
if [ $? -eq 0 ]; then
    eval "$__conda_setup"
else
    if [ -f "/opt/miniconda3/etc/profile.d/conda.sh" ]; then
        . "/opt/miniconda3/etc/profile.d/conda.sh"
    else
        export PATH="/opt/miniconda3/bin:$PATH"
    fi
fi
unset __conda_setup
# <<< conda initialize <<<

