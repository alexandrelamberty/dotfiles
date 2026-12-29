# Configuration packages

Each folder is one application and mirrors the home folder:
`config/i3/.config/i3/config` is linked to `~/.config/i3/config`. Commands that
only one application uses live in the same package, under `.local/bin`.

From the repository root:

```bash
stow --dir=config i3            # link
stow --dir=config --delete i3   # unlink
```

Keep caches, databases and secrets out of these folders.

## Private files

Addresses, accounts and hosts stay out of this repository. The public files work
without them, and also read these files if they exist:

| File in `~/.config/secrets` | Read by | For |
| --- | --- | --- |
| `rofi-links` | Rofi | Pages at home, in the format of `links` |
| `environment.zsh` | Zsh | Variables, such as `BAO_ADDR` and `LLAMACPP_URL` |
| `ssh` | SSH | Hosts at home |
| `git` | Git | The email of the author |
| `mutt` | Mutt | Mail accounts |
| `private-patterns` | `.githooks/pre-commit` | What must never be committed, one regular expression per line |
