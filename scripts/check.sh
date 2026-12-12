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
out="$(tmux -L "$sock" -f "$PWD/tmux/.config/tmux/tmux.conf" start-server \; show -g prefix 2>&1)"
echo "$out"
[[ $out == "prefix C-a" ]] || { echo "FAIL: tmux.conf did not load cleanly"; fail=1; }
tmux -L "$sock" kill-server 2>/dev/null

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
rm -rf "$sandbox"

echo
((fail)) && { echo "check FAILED"; exit 1; } || echo "check passed"
