# Changelog

## Unreleased

### Fixed
- **Neovim: Markdown files with code blocks raised `attempt to call method 'range' (a nil value)`.** The frozen `master` branch of nvim-treesitter does not work with current Neovim (seen on 0.13). The config now uses `main`, which needs Neovim 0.12+ and the `tree-sitter` CLI.

### Added
- **Ghostty opens in herdr.** The first window attaches to herdr in `~/Developer`. Leaving herdr gives a normal shell. Closing the last window now quits Ghostty, so the next launch attaches again; what runs in herdr is not affected.
- A Catppuccin Latte pixel-art banner at the top of the README.
- `go` in the `Brewfile`: Mason needs it to install `gopls`, which is in the language server list.
- Development tools in the `Brewfile`: `gh`, `yarn`, `tenv` (Terraform), `awscli`, `podman` and `docker-compose`. The README says how to install nvm and what to run on first use.
- `tree-sitter-cli` in the `Brewfile`; `make check` opens a Markdown file with a code block.

### Changed
- **Ghostty: solid background.** `background-opacity` is now `1` and the blur is gone. With a light theme, the window behind the terminal showed through the text.

## 2.2.1

### Fixed
- **Ghostty: `cmd+shift+w` closed the whole window.** The 2.0.0 rewrite dropped the explicit `cmd+shift+w = close_tab` line believing it was a default; Ghostty's default for that chord is `close_window`. It is back. (`cmd+alt+w` closes the tab, `cmd+w` the split.) The 2.0.0 note saying close bindings "are no longer re-declared" was wrong for this one.

### Fixed (also)
- **Ghostty: `font-thicken = true   # comment`** was an invalid value (Ghostty has no trailing comments), so the setting was rejected and the config reported an error. Comments now sit on their own line.

### Removed
- The WSL2 branch (`clip.exe`) of the tmux copy-mode clipboard binding. macOS keeps `pbcopy`; other systems fall back to `xclip`.

### Documented
- The optional herdr integration for Claude Code (what the hook does and does not do, how to install and undo it).

### Added
- `make check` validates the Ghostty config.

## 2.2.0 — herdr

### Fixed (found right after 2.2.0, shipped in 2.2.1)
- **Neovim: no line numbers after opening a file from the dashboard.** The dashboard turned `number`, `cursorline` and `list` off for its window and never restored them (and setting them with `vim.wo` also overwrote the global value). They are now set window-locally and restored when the dashboard closes. (#18)
- **Neovim: `lualine: There are some issues with your config`.** The theme `catppuccin` does not exist; it is `catppuccin-latte`. (#18)

### Added
- `herdr/` package: `~/.config/herdr/config.toml` in the repo, with the **Catppuccin Latte** theme (herdr defaulted to the dark `catppuccin`) and your existing settings (`onboarding = false`, system notifications). Keybindings are the herdr defaults on purpose.
- `herdr` in the `Brewfile`; `make check` runs `herdr config check` (it exits non-zero on a bad theme name or key).
- herdr keybindings in `docs/keybindings.md`.

### Changed
- README now presents herdr as the main multiplexer. tmux stays in the repo, unchanged.

### Not included (yet)
- `herdr integration install claude`: it writes a hook into `~/.claude` and is left for an explicit decision. Without it herdr cannot report Claude Code's working/blocked state precisely.

### Migration
```bash
git pull && make backup && make install      # links the herdr package
herdr server reload-config                   # or prefix + shift+r
```

## 2.1.0 — a theme that holds together

### Changed
- **tmux appearance, redone.** Rounded powerline pills on a bottom bar that is visibly distinct from the terminal background (it used the same colour before). Session pill turns red while the prefix is armed; the current window is mauve, others are quiet grey; zoom and bell markers inline; the "Claude is waiting" chip and a clock on the right (date and hostname dropped). Heavy mauve border on the active pane, visible-but-quiet border on the others; messages, popups and copy mode share the palette. The palette lives in `@`-options at the top of the section, so a new flavour is a one-block change.
- **Text colour is chosen by contrast ratio**, not by eye: light text only on mauve, blue and red (4.3–4.8:1); dark text on the pale accents (4.4–6.3:1). The old yellow chip used light text at 2.3:1.
- **`tmux-picker` (the `home` dashboard and the pickers)** still had hard-coded Gruvbox dark fzf colours; they are Latte now.

### Added
- `starship/` package: Catppuccin Latte powerline prompt. System + directory block, then separate pills for git, language runtimes and docker that disappear when empty (no stray separators outside a project). Starship 1.20 has no built-in Catppuccin powerline preset, so this is hand-written with a `catppuccin_latte` palette.
- `make check` now also verifies that the tmux palette expands and that the Starship config parses without warnings.

### Migration
```bash
git pull && make backup && make install   # links the new starship package
tmux source-file ~/.config/tmux/tmux.conf  # or prefix + r
```

## 2.0.0 — rewrite from scratch

### Added
- GNU Stow install (`make install | dry-run | uninstall | backup | check`) and a `Brewfile`.
- Neovim config in Lua, versioned in the repo (`nvim/`): lazy.nvim, catppuccin-latte, fzf-lua, oil, gitsigns, which-key, lualine, native LSP via mason, blink.cmp, treesitter, conform. Plugins pinned in `lazy-lock.json`.
- `~/.zshrc.local` for machine-specific settings.
- `scripts/check.sh`: lint plus sandboxed load of tmux and Neovim.

### Changed
- **One palette everywhere**: the tmux status bar was Gruvbox dark and the Ghostty cursor Gruvbox orange; both are Latte now.
- **Paths**: nothing refers to `~/Developer/me/terminal-setup` anymore. Scripts are on `PATH` from `~/.local/bin` (`picker.sh` → `tmux-picker`, `preview.sh` → `tmux-preview`, `claude-notify.sh` → `claude-notify`); tmux reads `~/.config/tmux/tmux.conf`.
  **Update your Claude Code hook** if it calls `tmux/claude-notify.sh`.
- **zsh startup**: nvm and sdkman load on first use; no `brew shellenv`, `go env` or `podman machine inspect` at startup; plain `compinit`; deduplicated PATH. `DOCKER_HOST` is now resolved on demand (`podman-env`, or automatically when you run `supabase`).
- **tmux**: sensible baseline, `prefix + r` reload kept, duplicate bindings removed (`g`, prefix arrows, `n`), the `status-right` format fixed (missing commas), tpm is optional, `set-clipboard on`.
- **Ghostty**: `copy-on-select = clipboard`; defaults for new tab/close are no longer re-declared.
- **Neovim**: swap files stay on; trailing whitespace is stripped by conform for every filetype except Markdown; `<leader>e` opens Oil instead of netrw.

### Removed
- `vim/` (vimrc, vendored themes, TypeScript syntax) and the `~/.vimrc` dependency. Neovim is the only editor; there is no offline fallback.
- Duplicate window-navigation keymaps, the custom quickfix formatter (fzf-lua replaces it), personal PATH entries (`.antigravity`, `.opencode`) from the shared zshrc — put them in `~/.zshrc.local`.
- `alias cat=bat`, and the `crc` helper (it launched Claude Code with `bypassPermissions`).

### Migration
```bash
brew bundle && make dry-run && make backup && make install
```
