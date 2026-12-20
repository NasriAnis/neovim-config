-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
-- Add any additional autocmds here with `vim.api.nvim_create_autocmd`

local group = vim.api.nvim_create_augroup("user_config", { clear = true })

-- Remember the last colorscheme (LazyVim restores it at startup, see plugins/colorscheme.lua)
vim.api.nvim_create_autocmd("ColorScheme", {
  group = group,
  callback = function(ev)
    require("util.colorscheme").save(ev.match)
  end,
  desc = "Persist colorscheme",
})

-- Custom gitsigns colors, reapplied after every colorscheme change
local function set_gitsigns_colors()
  vim.api.nvim_set_hl(0, "GitSignsAdd", { fg = "#89b482" })
  vim.api.nvim_set_hl(0, "GitSignsChange", { fg = "#d8a657" })
  vim.api.nvim_set_hl(0, "GitSignsDelete", { fg = "#ea6962" })
  vim.api.nvim_set_hl(0, "GitSignsTopdelete", { fg = "#ea6962" })
  vim.api.nvim_set_hl(0, "GitSignsChangedelete", { fg = "#d8a657" })
end
set_gitsigns_colors()
vim.api.nvim_create_autocmd("ColorScheme", {
  group = group,
  callback = set_gitsigns_colors,
  desc = "Gitsigns colors",
})
