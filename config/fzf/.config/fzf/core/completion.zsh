# -----------------------------------------------------------------------------
# FZF completion customizations
# -----------------------------------------------------------------------------

_fzf_compgen_path() {
  find -L "$1" \
    -mindepth 1 \
    \( -name '.*' -o -print \) \
    -not -path '*/.git/*' \
    -printf '%P\n' 2>/dev/null
}

# Use find to generate the list for directory completion
_fzf_compgen_dir() {
  find -L "$1" \
    -type d \
    -not -path '*/.git/*' \
    -printf '%P\n' 2>/dev/null
}

# Advanced customization of fzf options via _fzf_comprun function
# - The first argument to the function is the name of the command.
# - You should make sure to pass the rest of the arguments to fzf.
_fzf_comprun() {
    local command=$1
    shift
    case "$command" in
        tree)         find . -type d -not -path '*/.git/*' | fzf --preview 'tree -C {}' "$@";;
        cd)           fzf --preview 'tree -C {} | head -200'   "$@" ;;
        export|unset) fzf --preview 'printf "Variable: %s\\n" {}' "$@" ;;
        ssh)          fzf --preview 'ssh -G {} 2>/dev/null | sed -n "1,80p"' "$@" ;;
        *)            fzf --preview 'fzf-preview {}'            "$@" ;;
    esac
}
