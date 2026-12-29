#!/usr/bin/env bash
# Rofi script mode for past notifications, the newest first. Choosing one shows
# it again.

set -euo pipefail

case "${ROFI_RETV:-0}" in
    0)
        printf '\0no-custom\x1ftrue\n'
        entries="$(dunstctl history | jq -r '
            def text: gsub("<[^>]*>"; "") | gsub("[[:space:]]+"; " ");
            .data[0] | sort_by(-.id.data)[] |
            "\(.id.data)\t\(.appname.data | text)\t\(.summary.data + "  " + .body.data | text)"')"
        [[ -n "$entries" ]] || { printf '\0message\x1fNo past notifications.\n'; exit 0; }
        while IFS=$'\t' read -r id app text; do
            printf '%s\0icon\x1fpreferences-system-notifications\x1fmeta\x1f%s\x1finfo\x1f%s\n' "$text" "$app" "$id"
        done <<< "$entries"
        printf 'Clear the list\0icon\x1fedit-clear-all\x1finfo\x1fclear\n'
        ;;
    1)
        case "${ROFI_INFO:-}" in
            clear) dunstctl history-clear ;;
            [0-9]*) dunstctl history-pop "$ROFI_INFO" ;;
        esac
        ;;
esac
