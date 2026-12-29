# shellcheck shell=zsh
# ~/.config/zsh/vim-mode.zsh
# ZSH Vim mode

# ZLE is unavailable in non-TTY interactive checks and shell scripts.
[[ -t 0 && -t 1 ]] || return 0

bindkey -v
export KEYTIMEOUT=1

bindkey -v '^?' backward-delete-char

# Zsh Line Editor - Special Widgets

cursor_block='\e[1 q'
cursor_block_blink='\e[2 q'
cursor_beam='\e[5 q'
cursor_beam_blink='\e[6 q'

# Executed every time a keymap changes.
function zle-keymap-select () {
    case $KEYMAP in
        # Change the
        vicmd) echo -ne '\e[2 q';;      # block
        viins|main) echo -ne '\e[6 q';; # beam
    esac
}
zle -N zle-keymap-select

# Execute every time the line editor is started.
zle-line-init() {
    zle -K viins # Change the zle keymap to `vi insert` mode
    echo -ne "\e[6 q"
}
zle -N zle-line-init

echo -ne '\e[6 q' # Use beam shape cursor on startup.
autoload -Uz add-zsh-hook
_zsh_cursor_preexec() { echo -ne '\e[6 q'; }
add-zsh-hook preexec _zsh_cursor_preexec
