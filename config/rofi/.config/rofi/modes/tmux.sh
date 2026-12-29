#!/usr/bin/env bash
# Rofi script mode for Tmux sessions. Typing a new name creates a session.

set -euo pipefail

case "${ROFI_RETV:-0}" in
    0)
        printf '\0message\x1fType a new name to create a session.\n'
        "$HOME/.local/bin/tmux-list-sessions" | while IFS= read -r session; do
            printf '%s\0icon\x1fmenu-terminal\n' "$session"
        done
        ;;
    1|2)
        [[ -n "${1:-}" ]] || exit 0
        # A new session starts in the current directory. Rofi waits for the
        # script, so start the terminal on its own.
        cd "$HOME"
        setsid -f "${TERMINAL:-alacritty}" -e "$HOME/.local/bin/tmux-attach-session" --create "$1" >/dev/null 2>&1
        ;;
esac
