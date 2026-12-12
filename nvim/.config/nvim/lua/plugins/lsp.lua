return {
  -- Provides the default server definitions (cmd, filetypes, root markers).
  { "neovim/nvim-lspconfig", event = { "BufReadPre", "BufNewFile" } },

  -- Mason installs the server binaries; mason-lspconfig then calls
  -- vim.lsp.enable() for every installed server (Neovim 0.11 native LSP).
  {
    "mason-org/mason-lspconfig.nvim",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = { { "mason-org/mason.nvim", opts = {} }, "neovim/nvim-lspconfig" },
    opts = {
      ensure_installed = { "lua_ls", "ts_ls", "gopls", "bashls", "jsonls", "yamlls" },
    },
    config = function(_, opts)
      -- Make completion (blink.cmp) capabilities visible to every server.
      vim.lsp.config("*", { capabilities = require("blink.cmp").get_lsp_capabilities() })

      vim.diagnostic.config({
        severity_sort = true,
        virtual_text = { current_line = true },
        float = { border = "rounded" },
      })

      -- Neovim 0.11 already maps: grn rename, gra code action, grr references,
      -- gri implementation, grt type definition, gO symbols, K hover.
      vim.api.nvim_create_autocmd("LspAttach", {
        group = vim.api.nvim_create_augroup("user_lsp", { clear = true }),
        callback = function(ev)
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = ev.buf, desc = "Go to definition" })
          vim.keymap.set("n", "gD", vim.lsp.buf.declaration, { buffer = ev.buf, desc = "Go to declaration" })
        end,
      })

      require("mason-lspconfig").setup(opts)
    end,
  },

  -- Teaches lua_ls about the Neovim runtime (only for Lua files).
  { "folke/lazydev.nvim", ft = "lua", opts = {} },
}
