-- Formatters are external binaries (see the Brewfile: stylua, shfmt, prettier).
return {
  "stevearc/conform.nvim",
  event = "BufWritePre",
  cmd = "ConformInfo",
  keys = {
    {
      "<leader>cf",
      function()
        require("conform").format({ async = true, lsp_format = "fallback" })
      end,
      desc = "Format buffer",
    },
  },
  opts = {
    formatters_by_ft = {
      lua = { "stylua" },
      sh = { "shfmt" },
      javascript = { "prettier" },
      typescript = { "prettier" },
      javascriptreact = { "prettier" },
      typescriptreact = { "prettier" },
      json = { "prettier" },
      yaml = { "prettier" },
      go = { "gofmt" },
      -- An empty list opts out: trailing double spaces are a line break in Markdown.
      markdown = {},
      -- Every other filetype: just strip trailing whitespace.
      ["_"] = { "trim_whitespace" },
    },
    format_on_save = { timeout_ms = 1000, lsp_format = "fallback" },
  },
}
