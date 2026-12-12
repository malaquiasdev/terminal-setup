#!/usr/bin/env bash
# Move files that would conflict with `stow` out of the way (never deletes).
set -euo pipefail

REPO="$(cd "$(dirname "$0")/.." && pwd)"
DEST="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"
targets=(
  "$HOME/.zshrc"
  "$HOME/.tmux.conf"
  "$HOME/.config/tmux"
  "$HOME/.config/nvim"
  "$HOME/.config/ghostty/config"
  "$HOME/.local/bin/mdpreview"
  "$HOME/.local/bin/tmux-picker"
  "$HOME/.local/bin/tmux-preview"
  "$HOME/.local/bin/claude-notify"
)

moved=0
for t in "${targets[@]}"; do
  [[ -e $t || -L $t ]] || continue
  # Already managed by this repo? Leave it.
  if [[ -L $t && $(readlink "$t") == "$REPO"/* ]]; then continue; fi
  mkdir -p "$DEST/$(dirname "${t#"$HOME"/}")"
  mv "$t" "$DEST/${t#"$HOME"/}"
  echo "moved $t -> $DEST/${t#"$HOME"/}"
  moved=$((moved + 1))
done
((moved)) && echo "backup in $DEST" || echo "nothing to back up"
