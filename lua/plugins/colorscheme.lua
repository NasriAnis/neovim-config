-- Themes are lazy: lazy.nvim loads one automatically on `:colorscheme <name>`
-- (or via <leader>uC). The last one used is saved and restored at startup (util/colorscheme.lua).
return {
  { "rose-pine/neovim", name = "rose-pine" },
  { "Mofiqul/dracula.nvim", opts = { italic_comment = true } },
  { "catppuccin/nvim", name = "catppuccin" },
  { "navarasu/onedark.nvim", opts = { style = "darker" } },
  {
    "Mofiqul/vscode.nvim",
    opts = {
      transparent = true,
      italic_comments = true,
      style = "dark",
    },
  },
  {
    "LazyVim/LazyVim",
    opts = {
      -- last theme picked with <leader>uC, or "vscode" if none was saved yet
      colorscheme = function()
        require("util.colorscheme").apply("vscode")
      end,
    },
  },
}
