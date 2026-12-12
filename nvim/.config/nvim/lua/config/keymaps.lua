local map = vim.keymap.set

-- Esc clears search highlight.
map("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Clear search highlight" })

-- Windows: Ctrl + hjkl (tmux uses prefix + hjkl, Ghostty uses cmd + opt + arrows).
map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })

-- Splits: same letters as Ghostty (cmd+d / cmd+shift+d).
map("n", "<leader>d", "<cmd>vsplit<cr>", { desc = "Split right" })
map("n", "<leader>D", "<cmd>split<cr>", { desc = "Split down" })

map("n", "<leader>w", "<cmd>write<cr>", { desc = "Save" })
map("n", "<leader>q", "<cmd>quit<cr>", { desc = "Quit window" })

-- Keep the visual selection when indenting.
map("v", "<", "<gv")
map("v", ">", ">gv")

-- Markdown (+ Mermaid) preview in the browser; see bin/.local/bin/mdpreview.
map("n", "<leader>mp", function()
  vim.system({ "mdpreview", vim.fn.expand("%:p") })
end, { desc = "Markdown preview" })

-- Diagnostics.
map("n", "<leader>xd", vim.diagnostic.setloclist, { desc = "Diagnostics list" })
