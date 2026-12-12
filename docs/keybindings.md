# Keybindings

## Ghostty (`cmd` = super)
| Key | Action |
| --- | --- |
| `cmd+d` / `cmd+shift+d` | Split right / down |
| `cmd+opt+arrows` | Move between splits |
| `cmd+shift+arrows` | Resize split |
| `cmd+shift+enter` | Zoom split |
| `cmd+k` | Clear screen |
| `cmd+ctrl+r` | Reload config |

## tmux (prefix `Ctrl+a`)
| Key | Action |
| --- | --- |
| `\` / `-` | Split vertical / horizontal (keeps the directory) |
| `h j k l`, arrows, `Opt+arrows` | Move between panes |
| `Ctrl+Shift+←/→` | Move the window left / right |
| `a` | Previous window |
| `w` / `p` / `s` | Pickers (windows / sessions / switch) with live preview |
| `H` | Go to the `home` dashboard |
| `S` | New session |
| `A` then `P` | Pin a window, then peek at it in a popup |
| `G` | lazygit popup |
| `y` | Claude Code popup (one session per directory) |
| `x` | Kill pane (on `home`: kill the selected session) |
| `e` | Keep only this pane |
| `r` | Reload config |
| `v`, `y` (copy mode) | Begin selection / copy to the system clipboard |

## Neovim (leader `Space`)
| Key | Action |
| --- | --- |
| `<leader>ff` `fr` `fg` `fw` `fb` | Files / recent / grep / word under cursor / buffers |
| `<leader>e`, `-` | Explorer (float) / parent directory (Oil) |
| `Ctrl+h/j/k/l` | Move between windows |
| `<leader>d`, `<leader>D` | Split right / down |
| `<leader>w`, `<leader>q` | Save / quit window |
| `<leader>mp` | Markdown + Mermaid preview in the browser |
| `<leader>cf` | Format buffer |
| `gd`, `gD` | Definition / declaration |
| `grn` `gra` `grr` `gri` `grt` `gO` `K` | Rename / code action / references / implementation / type / symbols / hover (Neovim 0.11 defaults) |
| `]h` `[h`, `<leader>gp`, `<leader>gb` | Next/prev hunk, preview hunk, blame line |
| `<leader>xd` | Diagnostics list |

Press `<leader>` and wait: which-key lists everything. `<leader>fk` searches all keymaps.

## zsh
`tm` (home dashboard), `tm <name>` (attach or create), `setproxy <url>`, `showproxy`, `unsetproxy`, `podman-env`, `mdpreview <file|dir>`.
