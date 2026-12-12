vim.g.mapleader = " "
vim.g.maplocalleader = " "

local o = vim.opt

-- UI
o.number = true
o.cursorline = true
o.signcolumn = "yes"
o.scrolloff = 8
o.sidescrolloff = 8
o.showmode = false -- the statusline shows the mode
o.termguicolors = true
o.background = "light"
o.splitright = true
o.splitbelow = true
o.list = true
o.listchars = { tab = "» ", trail = "·", nbsp = "␣" }
o.shortmess:append("I") -- no intro screen (config.dashboard replaces it)

-- Editing
o.expandtab = true
o.tabstop = 2
o.shiftwidth = 2
o.smartindent = true
o.breakindent = true
o.undofile = true -- persistent undo; swap files stay ON (crash recovery)
o.confirm = true -- ask instead of failing on unsaved buffers
o.inccommand = "split" -- live preview of :s

-- Search
o.ignorecase = true
o.smartcase = true

-- Responsiveness
o.updatetime = 250
o.timeoutlen = 400
o.mouse = "a"

-- Use the system clipboard. Deferred: probing the provider is slow at startup.
vim.schedule(function()
  o.clipboard = "unnamedplus"
end)

-- Use ripgrep for :grep when available.
if vim.fn.executable("rg") == 1 then
  o.grepprg = "rg --vimgrep --smart-case"
  o.grepformat = "%f:%l:%c:%m"
end
