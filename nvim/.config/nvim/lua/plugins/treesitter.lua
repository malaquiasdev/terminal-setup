-- `main` branch: needs Neovim 0.12+, the tree-sitter CLI (Brewfile) and a C compiler.
-- It only installs parsers and queries; highlighting itself is Neovim's, so it is
-- started per buffer below.
local parsers = {
  "bash", "diff", "go", "javascript", "json", "lua", "markdown", "markdown_inline",
  "python", "regex", "rust", "toml", "tsx", "typescript", "vim", "vimdoc", "yaml",
}

return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false, -- the plugin does not support lazy-loading
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter").install(parsers) -- async; no-op when already installed

    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("user_treesitter", { clear = true }),
      desc = "Treesitter highlighting and indentation, when a parser is available",
      callback = function(ev)
        local lang = vim.treesitter.language.get_lang(ev.match)
        if not (lang and vim.treesitter.language.add(lang)) then
          return
        end
        vim.treesitter.start(ev.buf, lang)
        if vim.treesitter.query.get(lang, "indents") then
          vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
