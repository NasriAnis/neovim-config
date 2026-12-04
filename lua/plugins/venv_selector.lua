return {
  "linux-cultist/venv-selector.nvim",
  branch = "main",
  lazy = false, -- needed so it can auto-activate cached venvs on startup
  dependencies = {
    "neovim/nvim-lspconfig",
    "nvim-telescope/telescope.nvim",
    "nvim-lua/plenary.nvim",
  },
  keys = {
    { "<leader>cv", "<cmd>VenvSelect<cr>", desc = "Select VirtualEnv" },
  },
  opts = {
    options = {
      notify_user_on_venv_activation = true,
    },
  },
}
