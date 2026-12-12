# Changelog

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
