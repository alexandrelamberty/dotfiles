# FZF shell toolkit

This package provides a Zsh integration for FZF, with safe interactive helpers
for development, DevOps, infrastructure, and system administration work.
GNU Stow installs `.fzf.zsh` as `~/.fzf.zsh` and the modules below as
`~/.config/fzf`.

## Installation

List `config/fzf` in the profile, or run `stow --dir=config fzf` from the
repository root.

Use `--dry-run --backup DIR` to inspect the files that would be moved; the
dry-run does not move anything. Existing files are backed up with a timestamp
and their relative path preserved.

Requirements:

- Zsh and FZF
- GNU Stow
- `fd`/`fdfind`, `rg`, and `jq` are recommended
- `bat`/`batcat`, `tree`, `tmux`, `git`, `docker`, `kubectl`, `systemctl`,
  `nmcli`, and `smartctl` are optional and only used by their helpers

This package also owns the public FZF helper executables under
`~/.local/bin`: `fzf-preview`, `fzf-search` and `fzf-menu`. The last one is FZF
with these options and the colours of the current theme, for scripts and Tmux
popups. Generic public commands such as
`project-run`, `git-switch-branch`, and tmux session helpers delegate their
interactive pickers back into this package.

## Architecture

```text
~/.fzf.zsh
└── core/       shared options, completion, preview, helper functions
    commands/   normal shell commands; safe to call from scripts or aliases
    widgets/    ZLE wrappers; only these files bind keyboard shortcuts
    tools       list of the tools for the Alt-Space menu
    completers/ command-specific `**<TAB>` completion implementations
```

The distinction is deliberate:

- A command performs an operation and writes a result or changes system state.
- A widget adapts a command to the Zsh line editor by changing `BUFFER` or
  `LBUFFER` and calling `zle`.
- Aliases point to commands. Key bindings point to widgets.

This keeps the useful logic testable outside an interactive terminal and
prevents normal shell commands from accidentally calling ZLE-only operations.

## Default behavior

FZF uses `fd`, or `fdfind` as Debian names it, and falls back to `find`.
Searches include hidden files but exclude common generated or dependency-heavy
directories:

```text
.git .cache .venv node_modules vendor target dist build .terraform
```

The custom directory command reads the list from `FZF_SEARCH_EXCLUDES`. For
example, a local override can be placed after loading this package:

```zsh
FZF_SEARCH_EXCLUDES=(.git node_modules .terraform secrets)
```

The native Ctrl-T and Alt-C integrations use `FZF_DEFAULT_COMMAND` and
`FZF_ALT_C_COMMAND`; override those variables directly if their discovery
policy should differ.

FZF completion is triggered with `**<TAB>`:

```zsh
cd **<TAB>
ssh **<TAB>
kubectl config use-context **<TAB>
```

Native Zsh completion for `ssh <TAB>` uses the same SSH host inventory, so
plain TAB and FZF completion offer the same connection names.

The `rm` command is intentionally excluded from FZF directory completion.
Use explicit paths for destructive commands.

The history file should be treated as sensitive because it can contain
commands and arguments. The configuration stores it under FZF’s configured
history path; use a private home directory and a restrictive umask.

## Menu of all tools

Alt-Space lists every tool with its direct key, and runs the chosen one. Escape
goes back to the prompt. Text already on the command line is kept: a tool that
inserts something adds to it, and after any other tool it comes back.

The list is the file `~/.config/fzf/tools`, one tool per line:

```text
group | name | key | run
```

`run` is a Zsh widget that inserts into the command line, or any command.

## Key bindings

Bindings are active only in an interactive terminal with ZLE available.

| Binding | Action |
|---|---|
| Alt-Space | Menu of all tools |
| Ctrl-R | FZF history search, provided by FZF |
| Ctrl-T | FZF file picker, provided by FZF |
| Alt-C | FZF directory picker, provided by FZF |
| Ctrl-G | Custom directory picker |
| Alt-D | Drive inspector |
| Alt-G | Git file selector; inserts shell-quoted paths |
| Alt-K | Process selector and TERM killer |
| Alt-M | Manual-page selector |
| Alt-R | Ripgrep search and open at the selected line |
| Alt-S | SSH host selector; inserts `ssh host` |
| Alt-T | Open, create or close a Tmux session |
| Alt-W | Wi-Fi selector |
| Alt-O | Docker container selector |
| Alt-X | Kubernetes context selector |
| Alt-Y | Systemd service selector |

Tab marks several lines. Ctrl-Space is the Tmux prefix, so FZF does not use it.

Within FZF, `Alt-K`, `Alt-D`, and `Alt-U` retain their FZF navigation
meanings. The shell-level bindings only apply before FZF is opened.

## Commands and aliases

Useful command aliases include:

| Alias | Command |
|---|---|
| `fcd` | Select and change directory |
| `ff` | Native FZF file widget |
| `fgb` | Switch Git branch |
| `fgl` | Select a Git commit and print its SHA |
| `fman` | Select and display a manual page |
| `fps` | Select user processes and send TERM after confirmation |
| `frg` | Live ripgrep search and open the result |
| `fssh` | Select an SSH host and connect |
| `ftmux` | Open, create or close a Tmux session |
| `fkc` | Select and activate a Kubernetes context |
| `fsu` | Select a systemd service |

The Docker and Kubernetes selectors are read-only unless the explicitly named
command performs an action. The process killer and Kubernetes context switch
are the notable state-changing helpers and require deliberate confirmation or
an explicit command.

## Safety model

- No FZF completion is configured for `rm`.
- Process selection sends `TERM`, not `KILL`, and confirms the selected
  processes immediately before signalling them.
- Environment-variable completion previews names only; values are not printed.
- SSH hosts come from `~/.ssh/config` and the files it includes, through
  `ssh-list-hosts`. `known_hosts` and `/etc/hosts` are not read.
- Wi-Fi passwords are typed into `nmcli` and never passed as an argument.
- Git branch switching warns when the worktree is dirty and uses `git switch`.
- Previews run through the fzf-owned `fzf-preview` executable, which handles
  files, directories, and missing optional preview tools.

Do not use the process or infrastructure helpers blindly on production hosts.
They are convenience interfaces, not an authorization boundary.

## Validation

Check syntax and non-TTY loading:

```bash
for file in .config/fzf/**/*.zsh; do zsh -n "$file" || exit; done
env -u ZDOTDIR zsh -ic 'source "$HOME/.fzf.zsh"'
```

For an interactive binding check, start a fresh terminal after Stow has
installed the package and inspect a binding with:

```zsh
bindkey '^G'
bindkey '^[x'
```

If a dependency is absent, the corresponding command reports the missing
dependency and leaves the rest of the FZF integration usable.
