return {
  -- Fuzzy finder (needs `fzf` on PATH; ripgrep for grep; both in the Brewfile).
  {
    "ibhagwan/fzf-lua",
    cmd = "FzfLua",
    keys = {
      { "<leader>ff", "<cmd>FzfLua files<cr>", desc = "Find files" },
      { "<leader>fr", "<cmd>FzfLua oldfiles<cr>", desc = "Recent files" },
      { "<leader>fg", "<cmd>FzfLua live_grep<cr>", desc = "Grep" },
      { "<leader>fw", "<cmd>FzfLua grep_cword<cr>", desc = "Grep word under cursor" },
      { "<leader>fb", "<cmd>FzfLua buffers<cr>", desc = "Buffers" },
      { "<leader>fh", "<cmd>FzfLua helptags<cr>", desc = "Help" },
      { "<leader>fk", "<cmd>FzfLua keymaps<cr>", desc = "Keymaps" },
    },
    opts = {},
  },

  -- File explorer that edits the filesystem like a buffer.
  {
    "stevearc/oil.nvim",
    lazy = false, -- must load early to take over directory buffers
    keys = {
      { "<leader>e", "<cmd>Oil --float<cr>", desc = "Explorer" },
      { "-", "<cmd>Oil<cr>", desc = "Parent directory" },
    },
    opts = {
      default_file_explorer = true,
      view_options = { show_hidden = true },
      float = { max_width = 0.6, max_height = 0.7 },
    },
  },

  -- Git signs in the gutter.
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      on_attach = function(buf)
        local gs = require("gitsigns")
        local function map(lhs, rhs, desc)
          vim.keymap.set("n", lhs, rhs, { buffer = buf, desc = desc })
        end
        map("]h", function() gs.nav_hunk("next") end, "Next hunk")
        map("[h", function() gs.nav_hunk("prev") end, "Previous hunk")
        map("<leader>gp", gs.preview_hunk, "Preview hunk")
        map("<leader>gb", gs.blame_line, "Blame line")
      end,
    },
  },

  -- Shows pending keybindings (everything has a `desc`).
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      spec = {
        { "<leader>f", group = "find" },
        { "<leader>g", group = "git" },
        { "<leader>c", group = "code" },
        { "<leader>x", group = "diagnostics" },
      },
    },
  },

  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    opts = {
      options = { theme = "catppuccin-latte", globalstatus = true, component_separators = "", section_separators = "" },
    },
  },
}
