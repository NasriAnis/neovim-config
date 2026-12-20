return {
  "folke/snacks.nvim",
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
