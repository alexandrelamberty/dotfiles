# All keys

<!-- Written by docs/draw keys. Change the configuration files instead. -->

Read from the configuration files, where every key has its description.

[i3](#i3) · [Polybar](#polybar) · [Tmux](#tmux) · [FZF](#fzf) · [Ranger](#ranger) · [Neovim](#neovim)

## i3

Mod is the Windows key. Mod+F1 shows this list.

### i3: core launchers

| Key | Does |
| --- | --- |
| `Mod+F1` | Show this list of keys |
| `Mod+Return` | Open a terminal |
| `Mod+o` | Browse files |
| `Mod+x` | Open the Life command palette |
| `Mod+m` | List the Life memos |
| `Mod+n` | List the Life notes |
| `Mod+e` | Capture something in Life |
| `Mod+d` | Start an application |
| `Mod+Shift+d` | Run a system command |
| `Mod+s` | Connect to an SSH host |
| `Mod+w` | Open a web or LAN page |
| `Mod+t` | Open a Tmux session |
| `Mod+b` | Connect a Bluetooth device |
| `Mod+Shift+n` | Read past notifications |
| `Mod+Tab` | Go to an open window |

### i3: navigation

| Key | Does |
| --- | --- |
| `Mod+h` | Focus the window on the left |
| `Mod+j` | Focus the window below |
| `Mod+k` | Focus the window above |
| `Mod+l` | Focus the window on the right |

### i3: window movement

| Key | Does |
| --- | --- |
| `Mod+Shift+h` | Move the window left |
| `Mod+Shift+j` | Move the window down |
| `Mod+Shift+k` | Move the window up |
| `Mod+Shift+l` | Move the window right |

### i3: window size

| Key | Does |
| --- | --- |
| `Mod+Alt+h` | Make the window narrower |
| `Mod+Alt+j` | Make the window taller |
| `Mod+Alt+k` | Make the window shorter |
| `Mod+Alt+l` | Make the window wider |

### i3: window destruction

| Key | Does |
| --- | --- |
| `Mod+Shift+x` | Close the window |

### i3: layout control

| Key | Does |
| --- | --- |
| `Mod+Ctrl+h` | Put the next window beside this one |
| `Mod+Ctrl+v` | Put the next window below this one |
| `Mod+Ctrl+s` | Stack the windows |
| `Mod+Ctrl+t` | Show the windows as tabs |
| `Mod+Ctrl+space` | Tile the windows, or switch the direction |

### i3: window states

| Key | Does |
| --- | --- |
| `Mod+f` | Full screen on or off |
| `Mod+Shift+f` | Float the window, or tile it again |
| `Mod+Shift+s` | Keep a floating window on every workspace, or not |
| `Mod+space` | Switch between floating and tiled windows |
| `Mod+q` | Focus the parent container |

### i3: scratchpad

| Key | Does |
| --- | --- |
| `Mod+u` | Send the window to the scratchpad |
| `Mod+i` | Show or hide a scratchpad window |
| `Mod+c` | Show or hide Life |

### i3: system

| Key | Does |
| --- | --- |
| `Mod+Escape` | Lock the screen |
| `Mod+r` | Reload the i3 configuration |
| `Mod+Shift+r` | Restart i3, and keep the windows |
| `Mod+Shift+F5` | Save the workspace layout |
| `Mod+F5` | Restore the workspace layout |

### i3: screenshots

| Key | Does |
| --- | --- |
| `Print` | Screenshot of the whole screen |
| `Shift+Print` | Screenshot of a selected area |
| `Ctrl+Print` | Screenshot of the active window |
| `Alt+Print` | Copy a screenshot of a selected area |

### i3: screen recording

| Key | Does |
| --- | --- |
| `Mod+Print` | Record the screen in use |
| `Mod+Shift+Print` | Stop the recording |

### i3: zen / focus mode

| Key | Does |
| --- | --- |
| `Mod+z` | Float the window in the centre |

### i3: media keys

| Key | Does |
| --- | --- |
| `XF86AudioMute` | Mute or unmute the sound |
| `XF86AudioRaiseVolume` | Raise the volume, up to 100% |
| `XF86AudioLowerVolume` | Lower the volume |
| `XF86AudioMicMute` | Mute or unmute the microphone |
| `XF86Bluetooth` | Connect a Bluetooth device |
| `XF86Display` | Arrange the screens |
| `XF86Mail` | Open Proton Mail |
| `XF86MonBrightnessUp` | Make the screen brighter |
| `XF86MonBrightnessDown` | Make the screen darker |
| `XF86Tools` | Run a system command |
| `XF86WLAN` | Connect to a Wi-Fi network |

### i3: switch to workspace

| Key | Does |
| --- | --- |
| `Mod+1` to `0` | Go to workspace 1 to 10 |

### i3: move focused container to workspace

| Key | Does |
| --- | --- |
| `Mod+Shift+1` to `0` | Move the window to workspace 1 to 10 |

## Polybar

The bar works with the mouse.

| Key | Does |
| --- | --- |
| `Click` | Logo: run a system command |
| `Click` | Tmux: open a session |
| `Click` | Scratchpad: show or hide a window |
| `Click` | VPN: open Proton VPN |
| `Click` | Bell: pause or resume the notifications |
| `Right-click` | Bell: read past notifications |
| `Click` | Muted microphone: turn it on |
| `Right-click` | Muted microphone: open the sound settings |
| `Click` | Recording: stop it |
| `Click` | Updates: install them |
| `Right-click` | Volume: open the sound settings |
| `Click` | Clock: open the calendar |
| `Click` | Wi-Fi: connect to a network |

## Tmux

Press Ctrl+Space first. Ctrl+Space, then Space shows this list.

### Tmux: after Ctrl+Space

| Key | Does |
| --- | --- |
| `Ctrl+Space` | Send Ctrl-Space to the program |
| `R` | Reload the configuration |
| `Tab` | Go to the last session |
| `Ctrl+p` | Go to the previous window |
| `Ctrl+n` | Go to the next window |
| `c` | Open a window in this folder |
| `H` | Split side by side |
| `V` | Split stacked |
| `h` | Go to the pane on the left |
| `j` | Go to the pane below |
| `k` | Go to the pane above |
| `l` | Go to the pane on the right |
| `Alt+h` | Make the pane narrower |
| `Alt+j` | Make the pane taller |
| `Alt+k` | Make the pane shorter |
| `Alt+l` | Make the pane wider |
| `O` | Put all panes side by side |
| `P` | Stack all panes |
| `m` | Make this the large pane on the left |
| `M` | Make this the large pane on the right |
| `X` | Close the pane, without a question |
| `N` | Name the pane |
| `F` | Focus mode on or off |
| `Ctrl+f` | Open a file in a new pane |
| `Ctrl+s` | Connect to an SSH host |
| `Ctrl+r` | Run a project action |
| `r` | Run the last project action again |
| `Ctrl+t` | Choose a theme |
| `T` | Switch between light and dark |
| `g` | Open Lazygit |
| `b` | Switch branch |
| `G` | Open this repository as a session |
| `s` | Open, create or close a session |
| `u` | Open or copy a link on the screen |
| `t` | Show or hide the scratch terminal |
| `Space` | List these keys |
| `S` | Save the sessions |
| `Alt+r` | Restore the saved sessions |

### Tmux: in copy mode

| Key | Does |
| --- | --- |
| `v` | Select |
| `Ctrl+v` | Select a block |
| `y` | Copy to the clipboard |
| `Enter` | Copy to the clipboard |

## FZF

Alt+Space shows this list. Names without a modifier are commands.

### FZF: files

| Key | Does |
| --- | --- |
| `Ctrl+T` | Insert a file path |
| `Ctrl+G`, `fcd` | Go to a folder |
| `Ctrl+F` | Browse files in Ranger |
| `Alt+R`, `frg` | Search text as you type |
| `fzf-search` | Search text for one word |

### FZF: git

| Key | Does |
| --- | --- |
| `Alt+G` | Insert paths of repository files |
| `fgb` | Switch branch |
| `fgl` | Print the hash of a commit |

### FZF: project

| Key | Does |
| --- | --- |
| `pa` | Run a Make, npm or Taskfile action |

### FZF: shell

| Key | Does |
| --- | --- |
| `Ctrl+R` | Insert a command from the history |
| `Alt+M`, `fman` | Read a manual page |
| `theme` | Choose a theme |

### FZF: tmux

| Key | Does |
| --- | --- |
| `Alt+T`, `ftmux` | Open, create or close a session |
| `tmks` | Close a session |
| `tmgs` | Open this repository as a session |

### FZF: network

| Key | Does |
| --- | --- |
| `Alt+S`, `fssh` | Connect to an SSH host |
| `Alt+W` | Connect to a Wi-Fi network |

### FZF: system

| Key | Does |
| --- | --- |
| `Alt+K`, `fps` | Stop a process |
| `Alt+Y`, `fsu` | Insert a service name |
| `Alt+D` | Insert a drive, with its details |

### FZF: devops

| Key | Does |
| --- | --- |
| `Alt+O` | Insert a Docker container ID |
| `Alt+X` | Insert a Kubernetes context |
| `fkc` | Switch the Kubernetes context |

## Ranger

Only our own keys. `?` in Ranger lists all of them.

| Key | Does |
| --- | --- |
| `dT` | Move to the trash |
| `Ctrl+f` | Find a file with FZF |

## Neovim

Space, then wait a moment, shows this list.

| Key | Does |
| --- | --- |
| `Space b` | Buffers |
| `Space c` | Close Buffer |
| `Space D` | Dashboard |
| `Space e` | Explorer |
| `Space F` | Find files |
| `Space H` | No Highlight |
| `Space h` | Split below |
| `Space P` | Projects |
| `Space q` | Document Symbols |
| `Space T` | Find Text |
| `Space v` | Split right |
| `Space w` | Save |

### Neovim: dAP

| Key | Does |
| --- | --- |
| `Space d a` | Continue |
| `Space d b` | Toggle Breakpoint |
| `Space d I` | Breakpoint condition |
| `Space d i` | Step Into |
| `Space d j` | Log point message |
| `Space d l` | Repl Open |
| `Space d o` | Step Over |
| `Space d q` | Run Last |
| `Space d t` | Step Out |
| `Space d u` | Scopes |
| `Space d w` | Widget Hover |
| `Space d z` | UI |

### Neovim: files and folds

| Key | Does |
| --- | --- |
| `Space f C` | Close All |
| `Space f c` | Close |
| `Space f f` | Find file |
| `Space f n` | New file |
| `Space f O` | Open All |
| `Space f o` | Open |

### Neovim: git

| Key | Does |
| --- | --- |
| `Space g b` | Checkout branch |
| `Space g c` | Checkout commit |
| `Space g d` | Diff |
| `Space g g` | Lazygit |
| `Space g j` | Next Hunk |
| `Space g k` | Prev Hunk |
| `Space g l` | Blame |
| `Space g o` | Open changed file |
| `Space g p` | Preview Hunk |
| `Space g R` | Reset Buffer |
| `Space g r` | Reset Hunk |
| `Space g s` | Stage Hunk |
| `Space g u` | Undo Stage Hunk |

### Neovim: lSP

| Key | Does |
| --- | --- |
| `Space l a` | Code Action |
| `Space l d` | Document Diagnostics |
| `Space l f` | Format |
| `Space l i` | Info |
| `Space l I` | Installer Info |
| `Space l j` | Next Diagnostic |
| `Space l k` | Prev Diagnostic |
| `Space l l` | CodeLens Action |
| `Space l q` | Quickfix |
| `Space l r` | Rename |
| `Space l s` | Document Symbols |
| `Space l S` | Workspace Symbols |
| `Space l w` | Workspace Diagnostics |

### Neovim: plugins

| Key | Does |
| --- | --- |
| `Space p i` | Install |
| `Space p S` | Status |
| `Space p s` | Sync |
| `Space p u` | Update |

### Neovim: search

| Key | Does |
| --- | --- |
| `Space s b` | Checkout branch |
| `Space s c` | Colorscheme |
| `Space s C` | Commands |
| `Space s h` | Find Help |
| `Space s k` | Keymaps |
| `Space s M` | Man Pages |
| `Space s r` | Open Recent File |
| `Space s R` | Registers |

### Neovim: session

| Key | Does |
| --- | --- |
| `Space S d` | Don't save on exit |
| `Space S f` | Pick session |
| `Space S l` | Restore last |
| `Space S s` | Restore (this dir) |

### Neovim: terminal

| Key | Does |
| --- | --- |
| `Space t f` | Float |
| `Space t h` | Horizontal |
| `Space t n` | Node |
| `Space t p` | Python |
| `Space t t` | Htop |
| `Space t u` | NCDU |
