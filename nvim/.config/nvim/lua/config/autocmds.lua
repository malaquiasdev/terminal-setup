local augroup = function(name)
  return vim.api.nvim_create_augroup("user_" .. name, { clear = true }) -- clear: safe to re-source
end

vim.api.nvim_create_autocmd("TextYankPost", {
  group = augroup("yank"),
  desc = "Highlight yanked text",
  callback = function()
    vim.hl.on_yank()
  end,
})

-- Needs `focus-events on` in tmux (set in tmux.conf).
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter" }, {
  group = augroup("checktime"),
  desc = "Reload files changed on disk (e.g. by Claude Code)",
  callback = function()
    if vim.fn.mode() ~= "c" then
      vim.cmd("checktime")
    end
  end,
})

vim.api.nvim_create_autocmd("BufReadPost", {
  group = augroup("last_position"),
  desc = "Jump to the last cursor position",
  callback = function(ev)
    local mark = vim.api.nvim_buf_get_mark(ev.buf, '"')
    if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(ev.buf) then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  group = augroup("close_with_q"),
  pattern = { "qf", "help", "man", "checkhealth" },
  desc = "Close with q",
  callback = function(ev)
    vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = ev.buf, silent = true })
  end,
})

vim.api.nvim_create_autocmd("VimEnter", {
  group = augroup("dashboard"),
  callback = function()
    require("config.dashboard").open()
  end,
})
