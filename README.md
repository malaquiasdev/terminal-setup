<p align="center"><img src="docs/assets/banner.svg" alt="terminal-setup" width="100%"></p>

# terminal-setup

My terminal, as code: **Ghostty + herdr + Neovim + zsh** (tmux is still included), all in one light palette ([Catppuccin Latte](https://github.com/catppuccin/catppuccin)), installed as symlinks with [GNU Stow](https://www.gnu.org/software/stow/).

![version](https://img.shields.io/badge/version-2.2.1-8839ef)

## Install

```bash
git clone https://github.com/malaquiasdev/terminal-setup.git ~/Developer/me/terminal-setup
cd ~/Developer/me/terminal-setup

brew bundle            # Ghostty, font, neovim, tmux, stow, fzf, ripgrep, ...
make dry-run           # shows every symlink that would be created; changes nothing
make backup            # moves conflicting files to ~/.dotfiles-backup/<timestamp>
make install           # stow: symlink all packages into $HOME
```

`make install` is idempotent (it restows). If something in `$HOME` conflicts, Stow aborts **before** changing anything and tells you which file.
`make uninstall` removes the links. `make check` lints the scripts and loads every config in a sandbox.

First Neovim launch: lazy.nvim installs the plugins and Mason downloads the language servers (needs network). Close and reopen once the downloads finish; LSP attaches from the second launch on.

## Layout

Each directory is a Stow package that mirrors where its files land in `$HOME` (`dot-zshrc` becomes `.zshrc`):

| Package | Lands in | What |
| --- | --- | --- |
| `ghostty/` | `~/.config/ghostty/config` | Font, theme, split keybindings; opens herdr in `~/Developer` |
| `herdr/` | `~/.config/herdr/config.toml` | [herdr](https://herdr.dev) workspace manager for coding agents: Latte theme, default keybindings |
| `tmux/` | `~/.config/tmux/tmux.conf` | Config on the [tmux-sensible](https://github.com/tmux-plugins/tmux-sensible) baseline, rounded-pill Latte status bar |
| `nvim/` | `~/.config/nvim/` | Lua config: lazy.nvim, LSP, completion, treesitter, formatting |
| `starship/` | `~/.config/starship.toml` | Catppuccin Latte powerline prompt (needs a Nerd Font) |
| `zsh/` | `~/.zshrc` | Fast startup, lazy nvm/sdkman, proxy helpers |
| `bin/` | `~/.local/bin/` | `tmux-picker` (home dashboard), `tmux-preview`, `claude-notify`, `mdpreview` |

Machine-specific zsh settings (work proxy, extra PATH entries) go in `~/.zshrc.local`, which is sourced if present and never committed.

## Design choices (and who they came from)

- **Neovim** follows the LazyVim layout (`lua/config`, `lua/plugins`) and kickstart.nvim's habits: leader set first, a `desc` on every keymap, buffer-local LSP keymaps, augroups with `clear = true`, native `vim.lsp.config/enable` (Neovim 0.11). Plugins are pinned in `lazy-lock.json`.
- **zsh** targets [zsh-bench](https://github.com/romkatv/zsh-bench) latency: no subprocesses at startup, nvm/sdkman load on first use, plain `compinit`.
- **tmux** takes its baseline from tmux-sensible, then adds the home dashboard, Claude Code awareness and popups. [Keys](docs/keybindings.md).
- **Stow** over a hand-rolled script: it refuses to overwrite, has a native dry-run, and `stow -D` undoes cleanly.

## Notes

- `nvim-treesitter` is on its `main` branch, which needs Neovim 0.12+ and the `tree-sitter` CLI (both in the `Brewfile`). The old `master` branch breaks on Markdown code blocks in current Neovim.
- **Not in the `Brewfile`: nvm.** `.zshrc` loads it from `~/.nvm`, where Homebrew does not put it. Install it with `git clone --branch v0.42.0 https://github.com/nvm-sh/nvm.git ~/.nvm`, then `nvm install <version>` in a new shell.
- **First use of the container and Terraform tools.** `podman machine init && podman machine start` creates the VM (run `podman machine start` again after a reboot). `tenv tf install <version> && tenv tf use <version>` picks the Terraform version.
- tmux plugins (resurrect/continuum) are optional: install [tpm](https://github.com/tmux-plugins/tpm) to enable them; everything else works without it.
- **Claude Code in herdr (optional).** `herdr integration install claude` adds a `SessionStart` hook (`~/.claude/hooks/herdr-agent-state.sh`, plus an entry in `~/.claude/settings.json`). Inside herdr it tells the server which Claude session runs in which pane; outside herdr it exits immediately. It does **not** report working/blocked state. The script is generated and overwritten by herdr, so it is not in this repo. Undo with `herdr integration uninstall claude`; check with `herdr integration status`.
- Claude Code hooks should call `~/.local/bin/claude-notify` (it used to live at `tmux/claude-notify.sh`).

## License

[MIT](LICENSE)
