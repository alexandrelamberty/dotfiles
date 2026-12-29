"""Give the Polybar modules that read hardware or the clock a fixed value.

fixed-modules.py FILE   changes a copy of the modules file
"""

import re
import sys

VALUES = {
    "network-eth": "192.0.2.10",
    "network-eth-down": "1.2 MB/s",
    "network-eth-up": "84 KB/s",
    "volume": "60%",
    "date": "2026-01-05 10:00",
    "battery": "86%",
    "backlight": "70%",
    "memory": "31%",
    "cpu": "7%",
    "disk": "42%",
    "temperature": "46°C",
}


def fixed(name, module):
    if name.startswith("network-wlan"):
        return f"[module/{name}]\ntype = custom/text\nformat =\n\n"
    # The icon, its font and its colour stay those of the module.
    icon = re.search(r"^\S*prefix = (.+)$", module, re.M)
    font = re.search(r"^\S*prefix-font = (\d)$", module, re.M)
    if name == "battery":
        icon = re.search(r"^ramp-capacity-3 = (.+)$", module, re.M)
        font = re.search(r"^ramp-capacity-font = (\d)$", module, re.M)
    return "\n".join([
        f"[module/{name}]",
        "type = custom/text",
        "format = <label>",
        f"format-prefix = {icon[1]}",
        f"format-prefix-font = {font[1]}",
        "format-prefix-foreground = ${colors.highlight}",
        "format-prefix-padding-right = 1",
        f"label = {VALUES[name]}",
        "\n",
    ])


with open(sys.argv[1], encoding="utf-8") as file:
    parts = re.split(r"^(?=\[module/)", file.read(), flags=re.M)
for index, part in enumerate(parts):
    name = re.match(r"\[module/([\w-]+)\]", part)
    if name and (name[1] in VALUES or name[1].startswith("network-wlan")):
        parts[index] = fixed(name[1], part)
with open(sys.argv[1], "w", encoding="utf-8") as file:
    file.write("".join(parts))
