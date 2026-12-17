# brew bundle --file=Brewfile
cask "ghostty"
cask "font-jetbrains-mono-nerd-font"

# Core
brew "neovim"       # >= 0.12
brew "tree-sitter-cli" # builds the nvim-treesitter parsers
brew "herdr"        # terminal workspace manager for coding agents
brew "tmux"         # >= 3.2 (XDG config path)
brew "stow"         # installs the dotfiles as symlinks (see Makefile)

# Shell
brew "starship"
brew "eza"
brew "zsh-autosuggestions"
brew "zsh-syntax-highlighting"

# Search / git / tmux helpers
brew "fzf"          # Ctrl-R in zsh, pickers in tmux, fzf-lua in nvim
brew "ripgrep"      # grep in nvim
brew "fd"
brew "jq"           # Claude Code notifications
brew "lazygit"      # prefix + G in tmux

# Formatters used by conform.nvim
brew "stylua"
brew "shfmt"
brew "prettier"

# Development
brew "go"           # Mason builds gopls with it
brew "shellcheck"
brew "gh"
brew "yarn"         # classic (v1 lockfiles)
brew "tenv"         # Terraform versions: tenv tf install <version>
brew "awscli"
brew "podman"       # containers; first use: podman machine init && podman machine start
brew "docker-compose" # provider behind `podman compose`
