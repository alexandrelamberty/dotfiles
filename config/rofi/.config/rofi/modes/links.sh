#!/usr/bin/env bash
# Rofi script mode for the pages listed in ~/.config/rofi/links and, if it
# exists, in ~/.config/secrets/rofi-links.

set -euo pipefail

pages=("$HOME/.config/rofi/links")
private="$HOME/.config/secrets/rofi-links"
[[ ! -r "$private" ]] || pages+=("$private")

case "${ROFI_RETV:-0}" in
    0)
        while IFS='|' read -r group name address icon; do
            read -r group <<< "$group"
            [[ -z "$group" || "$group" == \#* ]] && continue
            # read trims the padding around each column
            read -r name <<< "$name"
            read -r address <<< "$address"
            read -r icon <<< "${icon:-}"
            if [[ -z "$icon" ]]; then
                case "$group" in
                    lan) icon=network-server ;;
                    *) icon=text-html ;;
                esac
            fi
            printf '%s  (%s)\0icon\x1f%s\x1fmeta\x1f%s\x1finfo\x1f%s\n' "$name" "$group" "$icon" "$address" "$address"
        done < <(cat -- "${pages[@]}")
        ;;
    1)
        [[ -n "${ROFI_INFO:-}" ]] || exit 0
        # Rofi waits for the script, so start the browser on its own.
        setsid -f "$HOME/.local/bin/launch-browser" "$ROFI_INFO" >/dev/null 2>&1
        ;;
esac
