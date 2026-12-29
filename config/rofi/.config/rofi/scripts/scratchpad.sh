#!/usr/bin/env bash
# Show or hide an i3 scratchpad window. With several windows, choose one first.

set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

# shellcheck source=lib.sh
source "$script_dir/lib.sh"

require_command i3-msg
require_command jq

mapfile -t scratchpad_entries < <("$HOME/.local/bin/scratch-list")
[[ ${#scratchpad_entries[@]} -gt 0 ]] || { rofi_message 'No scratchpad windows found.'; exit 0; }

scratchpad_ids=()
scratchpad_names=()
for entry in "${scratchpad_entries[@]}"; do
    scratchpad_ids+=("${entry%%$'\t'*}")
    scratchpad_names+=("${entry#*$'\t'}")
done

if [[ ${#scratchpad_names[@]} -eq 1 ]]; then
    selection=0
else
    selection="$(printf '%s\0icon\x1fpreferences-system-windows\n' "${scratchpad_names[@]}" | rofi_menu -format i -p Scratchpads)"
fi
[[ "$selection" =~ ^[0-9]+$ ]] || exit 0

window_id="${scratchpad_ids[selection]:-}"
[[ "$window_id" =~ ^[0-9]+$ ]] || exit 1
i3-msg "[con_id=$window_id] scratchpad show" >/dev/null
