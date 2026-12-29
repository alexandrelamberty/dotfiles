#!/usr/bin/env bash
# Shared helpers for standalone Rofi scripts.

rofi_menu() {
    rofi -dmenu -i -show-icons "$@"
}

rofi_message() {
    rofi -e "$1"
}

notify() {
    local title="$1"
    local message="$2"

    if command -v notify-send >/dev/null 2>&1; then
        notify-send "$title" "$message"
    else
        printf '%s: %s\n' "$title" "$message" >&2
    fi
}

require_command() {
    if ! command -v "$1" >/dev/null 2>&1; then
        rofi_message "Missing dependency: $1"
        return 1
    fi
}
