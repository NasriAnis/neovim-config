return {
  {
    "NasriAnis/recompile.nvim",
    dev = true,
    lazy = true,
    dependencies = { "tpope/vim-dispatch" },
    opts = { root = function() return LazyVim.root() end },
    keys = {
      { "<leader>mm", function() require("recompile").compile() end, desc = "Compile (ask for command)" },
      { "<leader>mr", function() require("recompile").recompile() end, desc = "Compile Again" },
    },
  },
  {
    "tpope/vim-dispatch",
    cmd = { "Dispatch", "Make", "Focus", "Start", "Copen", "AbortDispatch" },
    keys = {
      { "<leader>mo", "<cmd>Copen<cr>", desc = "Compile Output" },
      { "<leader>mk", "<cmd>AbortDispatch<cr>", desc = "Stop Compiling" },
    },
  },
  {
    "folke/which-key.nvim",
    opts = { spec = { { "<leader>m", group = "make / compile" } } },
  },
}
