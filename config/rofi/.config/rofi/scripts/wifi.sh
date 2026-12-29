#!/usr/bin/env bash
# This script lists all available Wi-Fi networks and allows the user to select one to connect to.
# Requires: nmcli, rofi, notify-send

set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

# shellcheck source=lib.sh
source "$script_dir/lib.sh"

require_command nmcli
require_command rofi
require_command notify-send

# Each line is the security, a tab and the name.
networks="$("$HOME/.local/bin/wifi-list" | sort -t $'\t' -k 2)"
[[ -n "$networks" ]] || { rofi_message 'No Wi-Fi networks found.'; exit 0; }

declare -A security=()
while IFS= read -r network; do
    security["${network#*$'\t'}"]="${network%%$'\t'*}"
done <<< "$networks"

ssid="$(while IFS= read -r network; do
    printf '%s\0icon\x1fnetwork-wireless-symbolic\n' "${network#*$'\t'}"
done <<< "$networks" | rofi_menu -p 'Wi-Fi network')"
[[ -n "$ssid" ]] || exit 0

failed() {
    rofi_message "Could not connect to $ssid. Check the password and the signal."
    exit 1
}

if [[ "${security["$ssid"]:---}" != "--" ]]; then
    # Prompt for the Wi-Fi password since the network is secured
    # Inject a password-specific theme: hide the empty list while retaining
    # the normal input bar and password masking.
    password="$(rofi -dmenu -i -password \
        -p 'Wi-Fi password' \
        -theme-str 'listview { enabled: false; }' < /dev/null)"
    [[ -n "$password" ]] || exit 0
    # On standard input, because other programs can read the arguments.
    printf '%s\n' "$password" | "$HOME/.local/bin/wifi-connect" "$ssid" >/dev/null || failed
else
    "$HOME/.local/bin/wifi-connect" "$ssid" </dev/null >/dev/null || failed
fi

notify 'Wi-Fi' "Connected to $ssid"
