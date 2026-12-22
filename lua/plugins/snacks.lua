-- this config's own docs/ folder, reachable from any project
local docs = vim.fn.stdpath("config") .. "/docs"

return {
  "folke/snacks.nvim",
  keys = {
    { "<leader>fd", function() Snacks.picker.files({ cwd = docs, title = "Config Docs" }) end, desc = "Find Config Docs" },
    { "<leader>fD", function() Snacks.picker.grep({ cwd = docs, title = "Search Config Docs" }) end, desc = "Search Config Docs" },
  },
  opts = {
    picker = {
      sources = {
        -- searches show dotfiles but respect .gitignore;
        -- inside the picker: <a-h> toggles hidden, <a-i> toggles ignored
        files = { hidden = true },
        grep = { hidden = true },
      },
    },
  },
}
