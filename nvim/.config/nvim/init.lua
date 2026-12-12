-- Neovim config. Stowed to ~/.config/nvim. Requires Neovim >= 0.11.
--
-- Layout (same convention as LazyVim / kickstart.nvim):
--   lua/config/*.lua   core: options, keymaps, autocmds, plugin-manager bootstrap
--   lua/plugins/*.lua  one lazy.nvim spec file per concern; all are auto-loaded
--
-- The leader must be set before any plugin loads, so options come first.
require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.lazy")
