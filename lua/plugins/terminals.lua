-- Terminals: several, full screen (termdeck.nvim). Inside one: <A-h>/<A-l> previous/next, <A-n> new,
-- <A-f> full screen or bottom panel, <Esc><Esc> normal mode, then q goes back to the code
local function term(name, ...)
  local args = { ... }
  return function()
    require("termdeck")[name](unpack(args))
  end
end

local keys = {
  { "<C-/>", term("toggle"), mode = { "n", "t" }, desc = "Toggle Terminals" },
  { "<C-_>", term("toggle"), mode = { "n", "t" }, desc = "which_key_ignore" }, -- how some terminals send <C-/>
  { "<leader>tt", term("toggle"), desc = "Toggle Terminals" },
  { "<leader>tn", term("new"), desc = "New Terminal (Root Dir)" },
  { "<leader>tl", term("list"), desc = "List Terminals" },
  { "<leader>tr", term("rename"), desc = "Rename Terminal" },
  { "<leader>tx", term("close"), desc = "Close Terminal" },
  { "<leader>ft", term("new"), desc = "New Terminal (Root Dir)" },
  { "<leader>fT", function() require("termdeck").new(vim.fn.getcwd()) end, desc = "New Terminal (cwd)" },
  { "<leader>qq", term("quit"), desc = "Quit All" }, -- asks if a terminal is still running
}
for i = 1, 9 do
  keys[#keys + 1] = { "<A-" .. i .. ">", term("go", i), mode = { "n", "t" }, desc = "Terminal " .. i }
end

return {
  {
    "NasriAnis/termdeck.nvim",
    dev = true,
    lazy = true,
    cmd = "Term", -- `nvim +Term` starts in a terminal
    keys = keys,
    opts = {
      root = function() return LazyVim.root() end,
      -- Claude Code moves 1 line per scroll tick by default, which feels slow (1 to 20)
      env = { CLAUDE_CODE_SCROLL_SPEED = "3" },
    },
  },
  {
    "nvim-lualine/lualine.nvim",
    opts = function(_, opts)
      table.insert(opts.sections.lualine_x, 1, {
        function() return package.loaded["termdeck"] and require("termdeck").component() or "" end,
      })
    end,
  },
  {
    "folke/which-key.nvim",
    opts = { spec = { { "<leader>t", group = "terminals" } } },
  },
}
