# Tmux

This package belongs to the [dotfiles](../../README.md). Stow links it to
`~/.config/tmux`.

## Files

- `tmux.conf`: options, status line, keys, popups and plugins.
- `theme.conf`: the colours, read from the active theme. The `theme` command loads
  it again after a switch.
- `scripts/`: what only Tmux uses. Commands that other menus share are in
  [`bin`](../../bin/README.md).

## Requirements

Ansible installs all of this. By hand, you need Tmux 3.5 or newer and:

| For | Program |
| --- | --- |
| Popups | FZF, with the `config/fzf`, `bin/tmux`, `bin/dev`, `bin/git` and `bin/system` packages |
| Copying | `xclip` (or `wl-copy`), and `notify-send` for its message |
| Files popup | Neovim |
| Project actions | `make`, a Node package manager with `jq`, or `task` with `jq` |
| Git popup | Lazygit |
| Links popup | `xdg-open` |
| Saving sessions | `tmux-resurrect` and `tmux-continuum`, see [Plugins](#plugins) |

## Keys

The prefix is Ctrl-Space. Prefix `Space` lists every key with its note and runs the
one you choose, so give each new key a note (`-N`).

| After the prefix | Action |
| --- | --- |
| `Space` | List the keys |
| `Ctrl-R` / `r` | Run a project action / run the last one again |
| `Ctrl-F` | Open files in new panes |
| `Ctrl-S` | Connect to an SSH host |
| `g` / `b` | Lazygit / switch branch |
| `G` | Open this repository as a session |
| `s` / `Tab` | Open, create or close a session / go to the last one |
| `t` | Show or hide the scratch terminal |
| `u` | Open or copy a link on the screen |
| `Ctrl-T` / `T` | Choose a theme / switch between light and dark |
| `F` | Focus mode: no status line, names in the borders |
| `N` | Name the pane, for focus mode |
| `H` / `V` | Split side by side / stacked |
| `h` `j` `k` `l` | Move between panes; repeats without the prefix |
| `Alt-H` `J` `K` `L` | Resize the pane; repeats without the prefix |
| `O` / `P` | All panes side by side / stacked |
| `m` / `M` | Make this the large pane on the left / right |
| `X` | Close the pane, without a question |
| `c`, `Ctrl-P` / `Ctrl-N` | New window, previous / next window |
| `S` / `Alt-R` | Save / restore the sessions |
| `R` | Reload the configuration |

In copy mode, `v` selects, `Ctrl-V` selects a block, and `y` or Enter copies. The
mouse scrolls, selects panes and drags borders. Hold Shift to select text with the
terminal instead.

## Project actions

The popup lists the Make targets, `package.json` scripts and Taskfile tasks from the
pane's folder up to the top of the repository. In a Makefile, the text after `##`
on the line of a target is its description:

```make
build: ## Build the server
```

Enter runs the action in a pane below, which stays open with the result. Alt-Enter
uses a window, for a development server. Alt-E lets you change the command first,
for example to add `HOST=…`. Commands with a word such as `wipe`, `shutdown` or
`restore` ask first; the list of words is in `project-run`. An action of more than
10 seconds sends a notification if you are not looking at it when it ends.

## Plugins

Resurrect and Continuum save the sessions every 10 minutes and restore them when
Tmux starts. The text in the panes is not saved, because it may hold secrets. Tmux
starts the commands `tmux-resurrect` and `tmux-continuum` from `PATH`; without them
it works as usual and saves nothing. Ansible installs both at a fixed version.

The saves need the status line. Focus mode hides it, so it saves once when you turn
it on, and the automatic saves continue when you turn it off.

## Check

Reload with prefix `R`. To see errors, run `tmux show-messages`.
