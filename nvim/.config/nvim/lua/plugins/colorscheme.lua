-- Catppuccin Latte: same palette as Ghostty and tmux.
return {
  "catppuccin/nvim",
  name = "catppuccin",
  lazy = false, -- the colorscheme must be ready before the first buffer draws
  priority = 1000,
  opts = {
    flavour = "latte",
    integrations = { fzf = true, gitsigns = true, which_key = true, blink_cmp = true, treesitter = true },
  },
  config = function(_, opts)
    require("catppuccin").setup(opts)
    vim.cmd.colorscheme("catppuccin-latte")
  end,
}
