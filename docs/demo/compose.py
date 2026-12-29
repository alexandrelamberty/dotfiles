#!/usr/bin/env python3
"""Put the notes on the pictures of the demo desktop, and draw the banner.

compose.py THEME FOLDER   FOLDER has the pictures, and gets one page per image
"""

import re
import sys
from html import escape
from pathlib import Path

import keys

DEMO = Path(__file__).resolve().parent
WIDTH = 1600
HEIGHTS = {"desktop": 960, "banner": 300, "themes": 716}
SECTION_HEIGHT = 800

TITLE = "dotfiles"
SUBTITLE = "One keyboard-driven desktop, on every machine."


def colours(theme):
    text = (keys.ROOT / "themes" / theme / "polybar.ini").read_text()
    return dict(re.findall(r"^([\w-]+) = (#\w+)", text, re.M))


def notes():
    for line in (DEMO / "notes").read_text().splitlines():
        if line.strip() and not line.startswith("#"):
            yield [part.strip() for part in line.split("|")]


def note(tool, colour, place, hint, chosen):
    # Rofi has no keys of its own: i3 opens its menus.
    known = keys.lookup("i3" if tool == "Rofi" else tool)
    left, top, width = place.split()
    lines = []
    for name in chosen.split(", "):
        if name not in known:
            sys.exit(f"docs/demo/notes: {tool} has no key {name}")
        key, text = known[name]
        lines.append(f"<p><kbd>{escape(key.split(',')[0])}</kbd><span>{escape(text)}</span></p>")
    return (
        f'<div class="note" style="left:{left}px;top:{top}px;width:{width}px;background:var(--{colour})">'
        f"<b>{tool}</b><i>{escape(hint)}</i>{''.join(lines)}</div>"
    )


def page(name, theme, body):
    variables = "".join(f"--{key}:{value};" for key, value in colours(theme).items())
    height = HEIGHTS.get(name, SECTION_HEIGHT)
    return f"""<!doctype html><meta charset="utf-8"><style>
:root {{ {variables} }}
body {{ width: {WIDTH}px; height: {height}px }}
{(DEMO / 'style.css').read_text()}</style><body class="{name}">{body}"""


def main(theme, folder):
    boards = {}
    tools = {}
    for picture, tool, colour, *rest in notes():
        boards.setdefault(picture, []).append(note(tool, colour, *rest))
        tools.setdefault(tool, colour)
    for picture, found in boards.items():
        body = f'<img src="{picture}.png">' + "".join(found)
        (folder / f"{picture}.html").write_text(page(picture, theme, body))

    tiles = "".join(f'<span style="background:var(--{colour})">{tool}</span>' for tool, colour in tools.items())
    body = f"<h1><em>~/</em>{TITLE}</h1><p>{SUBTITLE}</p><div>{tiles}</div>"
    (folder / "banner.html").write_text(page("banner", theme, body))

    shots = sorted((folder / "themes").glob("*.png"))
    body = "".join(f'<figure><img src="themes/{shot.name}"><figcaption>{shot.stem}</figcaption></figure>' for shot in shots)
    (folder / "themes.html").write_text(page("themes", theme, body))


if __name__ == "__main__":
    if len(sys.argv) != 3:
        sys.exit(__doc__)
    main(sys.argv[1], Path(sys.argv[2]))
