-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
-- Add any additional autocmds here with `vim.api.nvim_create_autocmd`

local group = vim.api.nvim_create_augroup("user_config", { clear = true })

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

-- Format on save in the background. Wrapped, not called here: LazyVim installs its own hook
-- after this file is loaded, and ours has to replace it.
local lazyvim_format_setup = LazyVim.format.setup
LazyVim.format.setup = function()
  lazyvim_format_setup()
  require("util.format").setup()
end

require("util.hover").setup() -- quick first `K`

-- Closing the last file leaves an empty [No Name] buffer. `:e` reuses it, but neo-tree opens
-- files with `:buffer`, which kept it around as a blank tab. Drop it once it's out of view;
-- only if it has no name, no text and no unsaved changes.
vim.api.nvim_create_autocmd("BufHidden", {
  group = group,
  callback = function(ev)
    -- scheduled: a buffer can't be deleted while it is being hidden
    vim.schedule(function()
      local buf = ev.buf
      if
        vim.api.nvim_buf_is_valid(buf)
        and vim.bo[buf].buflisted
        and vim.bo[buf].buftype == ""
        and not vim.bo[buf].modified
        and vim.api.nvim_buf_get_name(buf) == ""
        and #vim.fn.win_findbuf(buf) == 0
        and vim.api.nvim_buf_line_count(buf) == 1
        and vim.api.nvim_buf_get_lines(buf, 0, 1, false)[1] == ""
      then
        vim.api.nvim_buf_delete(buf, {})
      end
    end)
  end,
  desc = "Remove leftover blank buffers",
})
