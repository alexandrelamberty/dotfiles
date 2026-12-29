#!/usr/bin/env bash
# Rofi script mode for paired Bluetooth devices. Choosing one connects it, or
# disconnects it when it is connected.

set -euo pipefail

case "${ROFI_RETV:-0}" in
    0)
        printf '\0no-custom\x1ftrue\n'
        if devices="$("$HOME/.local/bin/bluetooth-list")"; then
            while IFS=$'\t' read -r address state name; do
                [[ -n "$address" ]] || continue
                [[ "$state" == connected ]] && name+='  (connected)'
                printf '%s\0icon\x1fbluetooth\x1finfo\x1f%s\n' "$name" "$address"
            done <<< "$devices"
        else
            printf '\0message\x1fBluetooth is not available.\n'
        fi
        printf 'Pair a new device\0icon\x1flist-add\x1finfo\x1fpair\n'
        ;;
    1)
        [[ -n "${ROFI_INFO:-}" ]] || exit 0
        # Rofi waits for the script, so start the command on its own.
        if [[ "$ROFI_INFO" == pair ]]; then
            setsid -f blueman-manager >/dev/null 2>&1
        else
            # shellcheck disable=SC2016
            setsid -f sh -c '"$HOME/.local/bin/bluetooth-toggle" "$1" || notify-send Bluetooth "That did not work. Is the device on and near?"' \
                sh "$ROFI_INFO" >/dev/null 2>&1
        fi
        ;;
esac
