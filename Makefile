# Dotfiles are symlinked into $HOME with GNU Stow: one package per directory,
# each mirroring the layout it should have under $HOME (dot-foo -> .foo).
PACKAGES := zsh tmux ghostty nvim starship herdr bin
STOW     := stow --dotfiles --no-folding --dir=$(CURDIR) --target=$(HOME)

.PHONY: help install dry-run uninstall backup check
help:
	@echo "make dry-run    show what install would do (changes nothing)"
	@echo "make backup     move conflicting files in \$$HOME to ~/.dotfiles-backup/<timestamp>"
	@echo "make install    symlink every package into \$$HOME (restows, idempotent)"
	@echo "make uninstall  remove the symlinks"
	@echo "make check      lint scripts and load every config in a throwaway sandbox"

dry-run:
	$(STOW) --no --verbose=1 --restow $(PACKAGES)

backup:
	@scripts/backup.sh

install:
	$(STOW) --restow $(PACKAGES)

uninstall:
	$(STOW) --delete $(PACKAGES)

check:
	@scripts/check.sh
