# Documentation

| Path | Holds |
| --- | --- |
| [`keys.md`](keys.md) | All keys, read from the configuration files |
| `images/` | The pictures in the main README |
| `draw` | Writes both |
| `demo/` | What `draw` uses |

```bash
docs/draw keys     # after a change to a key
docs/draw check    # fails if keys.md is out of date
docs/draw images   # after a change to the look, about 2 minutes
```

## The pictures

They are not screenshots of a real session. `demo/desktop` links the packages of
`demo/profile` into a temporary home folder, starts them on a virtual screen, and
takes the pictures there. The project, the IP address and the hardware values are
made up, so nothing private can end up in them. The desktop in use is not
touched.

`demo/notes` says which keys are on the paper notes. Their descriptions come from
the configuration files, and drawing stops if a key no longer exists.

It needs the programs of the desktop, their plugins, the font Iosevka Nerd Font
Mono installed for every user, and `Xvfb`, `xdotool`,
`maim`, `pngquant` and Chromium or Chrome. `docs/draw images` names what is
missing.
