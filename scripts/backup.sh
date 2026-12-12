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
  "$HOME/.config/starship.toml"
  "$HOME/.config/herdr/config.toml"
  "$HOME/.local/bin/mdpreview"
  "$HOME/.local/bin/tmux-picker"
  "$HOME/.local/bin/tmux-preview"
  "$HOME/.local/bin/claude-notify"
)

# A real directory (e.g. ~/.config/nvim) is "ours" when everything inside it is a
# link into this repo: stow creates the directories and links the files.
managed_dir() {
  local f
  while IFS= read -r -d '' f; do
    [[ -L $f && -e $f && $(readlink -f "$f") == "$REPO"/* ]] || return 1
  done < <(find "$1" ! -type d -print0)
}

moved=0
for t in "${targets[@]}"; do
  [[ -e $t || -L $t ]] || continue
  # Already managed? Only a *working* relative link into the repo counts. Old
  # absolute links (or broken ones) must be moved, or stow will conflict.
  if [[ -L $t ]]; then
    [[ -e $t && $(readlink "$t") != /* && $(readlink -f "$t") == "$REPO"/* ]] && continue
  elif [[ -d $t ]]; then
    managed_dir "$t" && continue
  fi
  mkdir -p "$DEST/$(dirname "${t#"$HOME"/}")"
  mv "$t" "$DEST/${t#"$HOME"/}"
  echo "moved $t -> $DEST/${t#"$HOME"/}"
  moved=$((moved + 1))
done
if ((moved)); then echo "backup in $DEST"; else echo "nothing to back up"; fi
