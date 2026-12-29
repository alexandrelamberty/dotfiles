# shellcheck shell=zsh
# ~/.config/zsh/keybindings.zsh
# ZSH Keybindings

# Key maps are meaningful only while ZLE owns a real terminal.
[[ -t 0 && -t 1 ]] || return 0

# Applications

# Browse files in Ranger, and stay in its last folder.
ranger-cd() {
    local last dir
    last="$(mktemp)" || return
    command ranger --choosedir="$last" "$@"
    dir="$(<"$last")"
    command rm -f -- "$last"
    [[ -d $dir ]] && cd -- "$dir"
}

# The text on the line comes back at the next prompt. The space keeps the
# command out of the history.
ranger-widget() {
    zle push-line
    BUFFER=' ranger-cd'
    zle accept-line
}
if command -v ranger >/dev/null 2>&1; then
    zle -N ranger-widget
    bindkey '^f' ranger-widget
fi

# History search
# Fzf already provides a keybinding with 'Ctrl+r' for the zsh history

# Load the functions
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search

# Add function to the line editor
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search

# Create bindings
bindkey "^k" up-line-or-beginning-search # Up
bindkey "^j" down-line-or-beginning-search # Down
