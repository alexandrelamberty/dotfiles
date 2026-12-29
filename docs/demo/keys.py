#!/usr/bin/env python3
"""Read the keys and their descriptions from the configuration files.

keys.py          write docs/keys.md
keys.py --check  fail if docs/keys.md is out of date
"""

import re
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
CONFIG = ROOT / "config"
PAGE = ROOT / "docs/keys.md"


def readable(key):
    """One notation for every tool: Ctrl+Space, Alt+h, Mod+Shift+d."""
    key = key.replace("$mod", "Mod").replace("Mod1", "Alt")
    key = re.sub(r"^<(.+)>$", r"\1", key)
    key = re.sub(r"(^|(?<=, ))(?:C|c|Ctrl)-", "Ctrl+", key)
    return re.sub(r"(^|(?<=, ))(?:M|Alt)-", "Alt+", key)


def described(path, binding, comment="#", shared=True):
    """Yield (section, key, description) for each binding under a "##" line.

    With shared, the bindings that follow each other have the same description.
    """
    section = text = ""
    for line in path.read_text().splitlines():
        if line.startswith(f"{comment} ## ") or line.startswith("## "):
            text = line.split("## ", 1)[1]
        elif match := re.match(binding, line):
            yield section, match[1], text
            text = text if shared else ""
        else:
            text = ""
            if title := re.match(r"# ([A-Z][A-Z /&]+)(?: \(.*\))?$", line):
                section = title[1].strip().capitalize()


def i3():
    folder = CONFIG / "i3/.config/i3"
    for name in ("keybinds.conf", "workspace-bindings.conf"):
        yield from described(folder / name, r"bind(?:sym|code) (\S+)")


def polybar():
    names = {"click-left": "Click", "click-right": "Right-click", "format": "Click"}
    folder = CONFIG / "polybar/.config/polybar/modules"
    for name in ("custom", "internal"):
        # A module without click settings has its action in the format.
        for _, key, text in described(folder / name / "modules.ini", r"(click-\w+|format|format-connected) = ", ";", shared=False):
            if text:
                yield "", names[key.replace("format-connected", "format")], text


def tmux():
    text = (CONFIG / "tmux/.config/tmux/tmux.conf").read_text()
    keys = re.findall(r'^bind (?:-r )?(-T \S+ )?-N "([^"]+)" (\S+)', text, re.M)
    for table, note, key in sorted(keys, key=lambda entry: entry[0]):
        yield "In copy mode" if table else "After Ctrl+Space", key, note


def fzf():
    for line in (CONFIG / "fzf/.config/fzf/tools").read_text().splitlines():
        if line.strip() and not line.startswith("#"):
            group, name, key, _ = (part.strip() for part in line.split("|"))
            yield group.capitalize(), key, name


def ranger():
    yield from described(CONFIG / "ranger/.config/ranger/rc.conf", r"map (\S+)")


def nvim():
    listing = subprocess.run(
        ["nvim", "-l", ROOT / "docs/demo/nvim-keys.lua", CONFIG / "nvim/.config/nvim"],
        check=True, capture_output=True, text=True,
    )
    for line in (listing.stdout or listing.stderr).splitlines():
        group, key, text = line.split("\t")
        yield group, key, text


TOOLS = {
    "i3": (i3, "Mod is the Windows key. Mod+F1 shows this list."),
    "Polybar": (polybar, "The bar works with the mouse."),
    "Tmux": (tmux, "Press Ctrl+Space first. Ctrl+Space, then Space shows this list."),
    "FZF": (fzf, "Alt+Space shows this list. Names without a modifier are commands."),
    "Ranger": (ranger, "Only our own keys. `?` in Ranger lists all of them."),
    "Neovim": (nvim, "Space, then wait a moment, shows this list."),
}


def lookup(tool):
    """Map each key of a tool, as readable() writes it, to its description."""
    found = {}
    for _, key, text in TOOLS[tool][0]():
        # Clicks share a name, so their description is the way to find them.
        found[text if tool == "Polybar" else readable(key).split(",")[0]] = (readable(key), text)
    return found


def rows(entries):
    """Join bindings that share a description, such as Mod+1 to 0."""
    joined = []
    for section, key, text in entries:
        key = readable(key)
        if joined and joined[-1][0] == section and joined[-1][3] == text and key.startswith("Mod+"):
            joined[-1][2] = key
        else:
            joined.append([section, key, key, text])
    for section, first, last, text in joined:
        yield section, first if first == last else f"{first} to {last.rsplit('+', 1)[1]}", text


def code(keys):
    cells = []
    for key in keys.replace(" to ", ", to ").split(", "):
        before, key = ("to ", key[3:]) if key.startswith("to ") else ("", key)
        key = key.replace("|", "\\|")
        cells.append(before + (f"`` {key} ``" if "`" in key else f"`{key}`"))
    return ", ".join(cells).replace(", to ", " to ")


def page():
    out = [
        "# All keys",
        "",
        "<!-- Written by docs/draw keys. Change the configuration files instead. -->",
        "",
        "Read from the configuration files, where every key has its description.",
        "",
        " · ".join(f"[{tool}](#{tool.lower()})" for tool in TOOLS),
    ]
    for tool, (read, intro) in TOOLS.items():
        out += ["", f"## {tool}", "", intro]
        current = None
        for section, key, text in rows(read()):
            if not text:
                sys.exit(f"{tool}: {key} has no description")
            if section != current:
                if section:
                    out += ["", f"### {tool}: {section[0].lower() + section[1:]}"]
                out += ["", "| Key | Does |", "| --- | --- |"]
                current = section
            out.append(f"| {code(key)} | {text} |")
    return "\n".join(out) + "\n"


if __name__ == "__main__":
    if sys.argv[1:] not in ([], ["--check"]):
        sys.exit(__doc__)
    if not sys.argv[1:]:
        PAGE.write_text(page())
    elif not PAGE.exists() or PAGE.read_text() != page():
        sys.exit("docs/keys.md is out of date. Run docs/draw keys.")
