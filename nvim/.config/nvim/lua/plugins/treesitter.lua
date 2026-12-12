-- Pinned to the frozen `master` branch on purpose: the `main` rewrite needs
-- Neovim 0.12 (it calls vim.list.*). When you upgrade to 0.12, switch to
-- branch = "main" and follow its README (new API, needs the tree-sitter CLI).
return {
  "nvim-treesitter/nvim-treesitter",
  branch = "master",
  build = ":TSUpdate",
  event = { "BufReadPost", "BufNewFile", "VeryLazy" },
  main = "nvim-treesitter.configs",
  opts = {
    ensure_installed = {
      "bash", "diff", "go", "javascript", "json", "lua", "markdown", "markdown_inline",
      "python", "regex", "rust", "toml", "tsx", "typescript", "vim", "vimdoc", "yaml",
    },
    highlight = { enable = true },
    indent = { enable = true },
  },
}
