-- Minimal start screen (no plugin). Shown only for a bare `nvim`.
local M = {}

local menu = {
  -- key, label, command, equivalent shortcut
  { "f", "files", "FzfLua files", "<Space>ff" },
  { "r", "recent", "FzfLua oldfiles", "<Space>fr" },
  { "g", "grep", "FzfLua live_grep", "<Space>fg" },
  { "w", "word", "FzfLua grep_cword", "<Space>fw" },
  { "b", "buffers", "FzfLua buffers", "<Space>fb" },
  { "e", "explorer", "Oil", "<Space>e" },
  { "c", "config", "edit " .. vim.fn.stdpath("config") .. "/init.lua", "" },
  { "l", "plugins", "Lazy", "" },
  { "q", "quit", "qa", "<Space>q" },
}

local logo = {
  "   ███╗   ██╗██╗   ██╗██╗███╗   ███╗",
  "   ████╗  ██║██║   ██║██║████╗ ████║",
  "   ██╔██╗ ██║██║   ██║██║██╔████╔██║",
  "   ██║╚██╗██║╚██╗ ██╔╝██║██║╚██╔╝██║",
  "   ██║ ╚████║ ╚████╔╝ ██║██║ ╚═╝ ██║",
  "   ╚═╝  ╚═══╝  ╚═══╝  ╚═╝╚═╝     ╚═╝",
}

local function is_empty_start()
  return vim.fn.argc() == 0
    and vim.api.nvim_buf_get_name(0) == ""
    and vim.api.nvim_buf_line_count(0) == 1
    and vim.api.nvim_get_current_line() == ""
end

function M.open()
  if not is_empty_start() then
    return
  end

  local lines, hints = { "" }, {}
  vim.list_extend(lines, logo)
  table.insert(lines, "")
  for _, m in ipairs(menu) do
    local left = string.format("   [%s]  %-10s", m[1], m[2])
    lines[#lines + 1] = left .. m[4]
    if m[4] ~= "" then
      hints[#lines] = { #left, #left + #m[4] }
    end
  end

  -- Center vertically.
  local pad = math.max(0, math.floor((vim.o.lines - #lines) / 2) - 1)
  for _ = 1, pad do
    table.insert(lines, 1, "")
  end

  local buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
  local ns = vim.api.nvim_create_namespace("dashboard")
  for idx, col in pairs(hints) do
    vim.api.nvim_buf_set_extmark(buf, ns, idx - 1 + pad, col[1], { end_col = col[2], hl_group = "Comment" })
  end

  vim.bo[buf].modifiable = false
  vim.bo[buf].buftype = "nofile"
  vim.bo[buf].bufhidden = "wipe"
  vim.bo[buf].filetype = "dashboard"
  vim.api.nvim_win_set_buf(0, buf)
  local win = vim.api.nvim_get_current_win()
  -- scope = "local" on purpose: `vim.wo[win].x = v` would ALSO overwrite the
  -- global value, and every later window would start without line numbers.
  local function set_local(opt, value)
    vim.api.nvim_set_option_value(opt, value, { scope = "local", win = win })
  end
  for _, opt in ipairs({ "number", "relativenumber", "cursorline", "list" }) do
    set_local(opt, false)
  end
  set_local("statusline", " ")
  -- Window options outlive the buffer: without this, a file opened from the
  -- dashboard reuses the window and inherits no line numbers, no cursorline.
  -- `opt<` resets a window-local option back to its global value.
  vim.api.nvim_create_autocmd("BufWinLeave", {
    buffer = buf,
    once = true,
    callback = function()
      if vim.api.nvim_win_is_valid(win) then
        vim.api.nvim_win_call(win, function()
          vim.cmd("setlocal number< relativenumber< cursorline< list< statusline<")
        end)
      end
    end,
  })

  for _, m in ipairs(menu) do
    vim.keymap.set("n", m[1], "<cmd>" .. m[3] .. "<cr>", { buffer = buf, nowait = true, desc = m[2] })
  end
  -- Any attempt to edit leaves the dashboard for a normal empty buffer.
  for _, k in ipairs({ "i", "a", "o", "I", "A", "O" }) do
    vim.keymap.set("n", k, "<cmd>enew<cr>" .. k, { buffer = buf, nowait = true })
  end
end

return M
