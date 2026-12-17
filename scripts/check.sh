#!/usr/bin/env bash
# Validate every config without touching the real $HOME or the running tmux.
set -uo pipefail
cd "$(dirname "$0")/.." || exit 1
fail=0
step() { printf '\n== %s\n' "$1"; }
run() { "$@" || { echo "FAIL: $*"; fail=1; }; }

step "shellcheck"
run shellcheck bin/.local/bin/tmux-picker bin/.local/bin/tmux-preview bin/.local/bin/claude-notify \
  bin/.local/bin/mdpreview scripts/*.sh

step "zsh syntax"
run zsh -n zsh/dot-zshrc

step "tmux config (private socket)"
sock="check-$$"
out="$(tmux -L "$sock" -f "$PWD/tmux/.config/tmux/tmux.conf" new-session -d -s chk \; show -g prefix 2>&1)"
echo "$out"
[[ $out == "prefix C-a" ]] || { echo "FAIL: tmux.conf did not load cleanly"; fail=1; }
left="$(tmux -L "$sock" display -p -t chk '#{E:status-left}' 2>&1)"
[[ $left == *"#1e66f5"* && $left != *"#{@"* ]] || { echo "FAIL: palette options did not expand in status-left"; fail=1; }
tmux -L "$sock" kill-server 2>/dev/null

step "ghostty config"
if command -v ghostty >/dev/null; then
  if ghostty +validate-config --config-file="$PWD/ghostty/.config/ghostty/config"; then echo "valid"; else echo "FAIL: ghostty config"; fail=1; fi
  # Ghostty's own default for cmd+shift+w is close_window (all tabs); we want close_tab.
  grep -qx 'keybind = super+shift+w=close_tab' "$PWD/ghostty/.config/ghostty/config" \
    || { echo "FAIL: cmd+shift+w is not bound to close_tab"; fail=1; }
else
  echo "skipped: ghostty not installed"
fi

step "starship config"
if command -v starship >/dev/null; then
  warn="$(STARSHIP_CONFIG="$PWD/starship/.config/starship.toml" STARSHIP_LOG=warn starship prompt 2>&1 >/dev/null)"
  if [[ -z $warn ]]; then echo "parses without warnings"; else echo "FAIL: $warn"; fail=1; fi
else
  echo "skipped: starship not installed"
fi

step "herdr config"
if command -v herdr >/dev/null; then
  if HERDR_CONFIG_PATH="$PWD/herdr/.config/herdr/config.toml" herdr config check; then :; else echo "FAIL: herdr config check"; fail=1; fi
else
  echo "skipped: herdr not installed"
fi

step "stow install in a sandbox HOME (conflict, backup, idempotency)"
if command -v stow >/dev/null; then
  fake="$(mktemp -d)"
  echo "# pre-existing" >"$fake/.zshrc"
  HOME="$fake" make -s install >/dev/null 2>&1 && { echo "FAIL: install should abort on a conflicting ~/.zshrc"; fail=1; }
  [[ $(cat "$fake/.zshrc") == "# pre-existing" ]] || { echo "FAIL: stow touched a conflicting file"; fail=1; }
  HOME="$fake" make -s backup >/dev/null || fail=1
  HOME="$fake" make -s install >/dev/null 2>&1 || { echo "FAIL: install after backup"; fail=1; }
  links="$(find "$fake" -type l -not -path '*/.dotfiles-backup/*' | wc -l | tr -d ' ')"
  echo "links created: $links"
  [[ $links -ge 22 ]] || { echo "FAIL: expected >= 22 links"; fail=1; }
  [[ $(HOME="$fake" make -s backup) == "nothing to back up" ]] || { echo "FAIL: backup is not idempotent"; fail=1; }
  HOME="$fake" make -s uninstall >/dev/null 2>&1 || fail=1
  [[ -z $(find "$fake" -type l -not -path '*/.dotfiles-backup/*') ]] || { echo "FAIL: uninstall left links"; fail=1; }
  rm -rf "$fake"
else
  echo "skipped: stow not installed"
fi

step "nvim (sandboxed XDG dirs, headless)"
sandbox="$(mktemp -d)"
mkdir -p "$sandbox/config"
ln -s "$PWD/nvim/.config/nvim" "$sandbox/config/nvim"
export XDG_CONFIG_HOME="$sandbox/config" XDG_DATA_HOME="$sandbox/data" \
       XDG_STATE_HOME="$sandbox/state" XDG_CACHE_HOME="$sandbox/cache"
run nvim --headless "+Lazy! restore" +qa
nvim --headless +"lua vim.defer_fn(function() \
  io.stdout:write(vim.g.colors_name == 'catppuccin-latte' and 'colorscheme ok\n' or 'colorscheme MISSING\n'); \
  vim.cmd('qa!') end, 500)" 2>&1
# Regression: a file opened from the dashboard must get line numbers back.
nvim --headless +"lua vim.defer_fn(function() vim.cmd('edit ' .. vim.fn.fnameescape('$PWD/VERSION')); \
  io.stdout:write((vim.wo.number and vim.wo.cursorline and vim.wo.list) and 'dashboard->file options ok\n' or 'dashboard->file options BROKEN\n'); \
  vim.cmd('qa!') end, 500)" 2>&1
# Regression: the lualine theme must exist (a missing one only shows a warning at runtime).
nvim --headless +"lua io.stdout:write(pcall(require, 'lualine.themes.catppuccin-latte') and 'lualine theme ok\n' or 'lualine theme MISSING\n'); vim.cmd('qa!')" 2>&1
# Regression: code blocks in Markdown (injected parsers) crashed nvim-treesitter's old `master` branch.
printf '# t\n\n~~~lua\nlocal a = 1\n~~~\n' >"$sandbox/t.md"
ts="$(nvim --headless +"lua require('nvim-treesitter').install({ 'markdown', 'markdown_inline', 'lua' }):wait(120000); \
  vim.cmd('edit ' .. vim.fn.fnameescape('$sandbox/t.md')); \
  local ok, err = pcall(function() vim.treesitter.get_parser(0):parse(true) end); \
  local on = vim.treesitter.highlighter.active[vim.api.nvim_get_current_buf()] ~= nil; \
  io.stdout:write((ok and on) and 'markdown treesitter ok\n' or ('markdown treesitter BROKEN: ' .. tostring(err) .. '\n')); \
  vim.cmd('qa!')" +qa! 2>&1)" # +qa!: quit even if the Lua above errors
if [[ $ts == *"markdown treesitter ok"* ]]; then echo "markdown treesitter ok"; else echo "FAIL: $ts"; fail=1; fi
rm -rf "$sandbox"

echo
((fail)) && { echo "check FAILED"; exit 1; } || echo "check passed"
