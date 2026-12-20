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

-- The vscode theme colors neo-tree's "dotfile" group blue, and neo-tree reuses it for
-- gitignored/hidden items, so ignored files (build/, .cache, *.log, …) look highlighted.
-- Dim them grey like VS Code does (#8C8C8C), and drop the background on dimmed text.
local function fix_vscode_neotree_colors()
  if vim.g.colors_name ~= "vscode" then
    return
  end
  local dim = { fg = "#8C8C8C" }
  vim.api.nvim_set_hl(0, "NeoTreeDotfile", dim)
  vim.api.nvim_set_hl(0, "NeoTreeGitIgnored", dim)
  vim.api.nvim_set_hl(0, "NeoTreeHiddenByName", dim)
  vim.api.nvim_set_hl(0, "NeoTreeDimText", { fg = "#6B6B6B" })
end
fix_vscode_neotree_colors()
vim.api.nvim_create_autocmd("ColorScheme", {
  group = group,
  callback = fix_vscode_neotree_colors,
  desc = "Neo-tree colors for the vscode theme",
})
