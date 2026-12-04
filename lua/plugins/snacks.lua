return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        explorer = {
          hidden = true, -- show dotfiles
          ignored = true, -- show gitignored files
        },
        files = { hidden = true, ignored = true },
        grep = { hidden = true, ignored = true },
      },
    },
  },
}
