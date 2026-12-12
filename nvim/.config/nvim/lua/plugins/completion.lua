return {
  "saghen/blink.cmp",
  version = "1.*", -- release tags ship a prebuilt binary (no Rust toolchain needed)
  event = "InsertEnter",
  opts = {
    -- "default": <C-y> accept, <C-n>/<C-p> select, <C-space> open docs, <C-e> hide
    keymap = { preset = "default" },
    completion = { documentation = { auto_show = true, auto_show_delay_ms = 300 } },
    sources = {
      default = { "lazydev", "lsp", "path", "buffer" },
      providers = { lazydev = { name = "LazyDev", module = "lazydev.integrations.blink", score_offset = 100 } },
    },
    signature = { enabled = true },
  },
}
