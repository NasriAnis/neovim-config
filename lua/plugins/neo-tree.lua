-- File tree sidebar. Base setup (<leader>e, <leader>ge, <leader>be, l/h to open/close,
-- Y copy path, O system open) comes from the editor.neo-tree extra.
return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = {
    window = { width = 32 },
    default_component_configs = {
      indent = { with_markers = true }, -- vertical indent guides
      -- file names are colored by git status; plus one letter on the right, like VS Code
      git_status = {
        symbols = {
          added = "A",
          modified = "M",
          deleted = "D",
          renamed = "R",
          untracked = "U",
          ignored = "",
          unstaged = "",
          staged = "",
          conflict = "!",
        },
      },
    },
    filesystem = {
      -- `nvim <folder>`: the tree takes the whole window; opening a file replaces it
      -- (no blank buffer left behind). <leader>e opens it as a sidebar as usual.
      hijack_netrw_behavior = "open_current",
      -- still jump to the current file, but don't collapse folders that were opened
      follow_current_file = { enabled = true, leave_dirs_open = true },
      filtered_items = {
        hide_dotfiles = false,
        hide_gitignored = false, -- shown, but dimmed
        hide_by_name = { ".git" }, -- H toggles hidden items
        never_show = { ".DS_Store", "thumbs.db" },
      },
    },
  },
}
