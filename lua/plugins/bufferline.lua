-- The buffer tabs show only once a real file is open. So `nvim <folder>` (neo-tree full
-- screen) and the dashboard have no tab bar, and it appears with the first file.

--- true when a path is a real file (not empty, not a directory)
local function is_file(name)
  return name ~= "" and vim.fn.isdirectory(name) == 0
end

local function has_file_buffer()
  for _, buf in ipairs(vim.api.nvim_list_bufs()) do
    if vim.bo[buf].buflisted and vim.bo[buf].buftype == "" and is_file(vim.api.nvim_buf_get_name(buf)) then
      return true
    end
  end
  return false
end

return {
  "akinsho/bufferline.nvim",
  init = function()
    -- decide from the command line before the first screen draw, so the bar doesn't jump in
    local show = false
    for _, arg in ipairs(vim.fn.argv()) do
      if is_file(arg) then
        show = true
      end
    end
    vim.o.showtabline = show and 2 or 0

    vim.api.nvim_create_autocmd({ "BufEnter", "BufAdd", "BufDelete", "BufWipeout" }, {
      group = vim.api.nvim_create_augroup("user_bufferline_toggle", { clear = true }),
      callback = function()
        -- scheduled: during BufDelete the buffer is still listed
        vim.schedule(function()
          -- the full-screen terminals have their own bar (termdeck.nvim)
          local status = has_file_buffer() and not vim.t.termdeck and 2 or 0
          if vim.o.showtabline ~= status then
            vim.o.showtabline = status
          end
        end)
      end,
      desc = "Show the buffer tabs only when a file is open",
    })
  end,
  opts = {
    options = {
      always_show_bufferline = true,
      auto_toggle_bufferline = false, -- showtabline is managed above
      -- don't show the folder buffer from `nvim <folder>` as a tab
      custom_filter = function(buf)
        return vim.fn.isdirectory(vim.api.nvim_buf_get_name(buf)) == 0
      end,
    },
  },
}
