return {
  {
    "NeogitOrg/neogit",
    cmd = "Neogit",
    dependencies = { "nvim-lua/plenary.nvim", "sindrets/diffview.nvim" },
    opts = {
      kind = "tab",
      integrations = { diffview = true },
    },
    keys = {
      { "<leader>gg", "<cmd>Neogit<cr>", desc = "Neogit" },
    },
  },

  {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewToggleFiles", "DiffviewFileHistory" },
    keys = {
      { "<leader>gvo", "<cmd>DiffviewOpen<cr>", desc = "Diff working tree" },
      { "<leader>gvm", "<cmd>DiffviewOpen origin/HEAD...HEAD<cr>", desc = "Diff vs default branch" },
      { "<leader>gvf", "<cmd>DiffviewFileHistory %<cr>", desc = "File history (current file)" },
      { "<leader>gvh", "<cmd>DiffviewFileHistory<cr>", desc = "File history (repo)" },
      { "<leader>gvc", "<cmd>DiffviewClose<cr>", desc = "Close diffview" },
    },
    opts = {
      enhanced_diff_hl = true,
      view = {
        default = { layout = "diff2_horizontal" },
        merge_tool = { layout = "diff3_horizontal", disable_diagnostics = true },
      },
    },
  },

  -- LazyVim's on_attach is kept (]h/[h, <leader>gh*, ih textobject).
  -- Colors are set in config/autocmds.lua.
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      current_line_blame = true, -- Zed-style inline blame
      current_line_blame_opts = { delay = 400 },
    },
  },

  {
    "folke/snacks.nvim",
    keys = {
      -- in the picker: <c-a> creates a branch from the typed name, <c-x> deletes one
      { "<leader>gc", function() Snacks.picker.git_branches() end, desc = "Checkout Branch" },
    },
  },

  {
    "folke/which-key.nvim",
    opts = { spec = { { "<leader>gv", group = "diffview" } } },
  },
}
