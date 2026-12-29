# shellcheck shell=zsh
# ~/.config/zsh/utils.zsh
# Shared Zsh loading helpers.

: "${ZDOTDIR:=${XDG_CONFIG_HOME:-$HOME/.config}/zsh}"
ZSH_PLUGIN_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/zsh/plugins"

# Sourcing files --------------------------------------------------------------

# Source files if they exist
zsh_add_file() {
    local file="$ZDOTDIR/$1"
    [[ -f "$file" ]] && source "$file"
}

zsh_add_plugin() {
    local repo="$1"
    local entrypoint="${2:-}"
    local plugin_name="${repo##*/}"
    local plugin_dir="$ZSH_PLUGIN_DIR/$plugin_name"
    local -a candidates

    # Plugins are installed explicitly by ../bootstrap-plugins.sh, never while
    # starting a shell. A missing optional plugin must not break startup.
    [[ -d "$plugin_dir" ]] || return 0

    if [[ -n "$entrypoint" ]]; then
        candidates=("$plugin_dir/$entrypoint"(N))
    else
        candidates=("$plugin_dir"/*.plugin.zsh(N))
        (( ${#candidates[@]} )) || candidates=("$plugin_dir"/*.zsh(N))
    fi
    (( ${#candidates[@]} )) || return 0

    source "$candidates[1]"
}

zsh_add_completion() {
    local repo="$1"
    local plugin_name="${repo##*/}"
    local plugin_dir="$ZSH_PLUGIN_DIR/$plugin_name"

    [[ -d "$plugin_dir" ]] || return 0
    typeset -gU fpath

    [[ -d "$plugin_dir/src" ]] && fpath=("$plugin_dir/src" $fpath)
    fpath=("$plugin_dir" $fpath)

}
