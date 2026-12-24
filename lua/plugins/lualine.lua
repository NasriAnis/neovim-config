-- Status line at the bottom. The terminal widget is added in terminals.lua.
return {
  "nvim-lualine/lualine.nvim",
  opts = function(_, opts)
    opts.sections.lualine_z = {} -- LazyVim shows the time here
  end,
}
