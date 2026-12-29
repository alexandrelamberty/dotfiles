#!/usr/bin/env bash
# Rofi script mode for the commands listed in ~/.config/rofi/system.

set -euo pipefail

# Print each command as tab-separated fields, without the column padding.
commands() {
    awk -F '|' -v OFS='\t' '
        /^[[:space:]]*(#|$)/ { next }
        { for (i = 1; i <= 5; i++) gsub(/^[[:space:]]+|[[:space:]]+$/, "", $i)
          print $2, $1, $4, $5, $3 }
    ' "$HOME/.config/rofi/system"
}

# Rofi waits for the script, so start the command on its own.
run() {
    setsid -f "$@" >/dev/null 2>&1
}

[[ "${ROFI_RETV:-0}" != 0 ]] || {
    printf '\0no-custom\x1ftrue\n'
    commands | while IFS=$'\t' read -r name group icon _; do
        printf '%s  (%s)\0icon\x1f%s\x1finfo\x1f%s\n' "$name" "$group" "$icon" "$name"
    done
    exit 0
}

# ROFI_INFO holds the chosen name. "Yes" in the confirmation adds "yes:".
chosen="${ROFI_INFO:-}"
[[ -n "$chosen" ]] || exit 0

row="$(commands | awk -F '\t' -v name="${chosen#yes:}" '$1 == name { print $4 "\t" $5; exit }')"
how="${row%%$'\t'*}"
command="${row#*$'\t'}"
[[ -n "$command" ]] || exit 1

if [[ "$how" == confirm && "$chosen" != yes:* ]]; then
    printf '\0prompt\x1f%s?\n\0no-custom\x1ftrue\n\0new-selection\x1f0\n' "$chosen"
    printf 'No\nYes\0info\x1fyes:%s\n' "$chosen"
elif [[ "$how" == terminal ]]; then
    # shellcheck disable=SC2016
    run "${TERMINAL:-alacritty}" -e sh -c 'sh -c "$1"; printf "\nPress Enter to close. "; read -r _' sh "$command"
else
    run sh -c "$command"
fi
