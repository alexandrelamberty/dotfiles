fzf-drive() {
  lsblk -dn -o NAME,SIZE,MODEL,TYPE |
    fzf \
      --prompt="Drives > " \
      --header="Select a drive for inspection" \
      --border=none \
      --preview '
        DEV=/dev/{1}

        echo "=== BASIC INFO ==="
        lsblk -o NAME,SIZE,FSTYPE,MOUNTPOINT,MODEL,UUID "$DEV"

        echo
        echo "=== UDEV INFO ==="
        udevadm info --query=all --name="$DEV" 2>/dev/null | head -n 40

        echo
        echo "=== SMART INFO ==="
        command -v smartctl >/dev/null && smartctl -i "$DEV" 2>/dev/null
      ' \
      --preview-window=right:70%
}
