-- File tree sidebar. Base setup (<leader>e, <leader>ge, <leader>be, l/h to open/close,
-- Y copy path, O system open) comes from the editor.neo-tree extra.

--- Show where the current file is in the sidebar (opens it if needed). The cursor stays in the file.
local function locate_file()
  local file = vim.api.nvim_buf_get_name(0)
  if vim.bo.buftype ~= "" or not vim.uv.fs_stat(file) then
    vim.notify("This buffer isn't a file on disk", vim.log.levels.WARN)
    return
  end
  local command = require("neo-tree.command") -- also lazy-loads neo-tree
  local root = require("neo-tree.sources.manager").get_state("filesystem").path
  local in_tree = root and vim.startswith(file, root:gsub("/$", "") .. "/")
  command.execute({
    action = "show",
    position = "left",
    dir = not in_tree and LazyVim.root() or nil, -- keep the tree's folder when the file is in it
    reveal_file = file,
    reveal_force_cwd = true, -- don't ask when the file is outside the project
  })
end

return {
  "nvim-neo-tree/neo-tree.nvim",
  keys = {
    { "<leader>fl", locate_file, desc = "Locate File in NeoTree" },
  },
  -- replaces the init from the neo-tree extra, which only handles the folder given at startup
  init = function()
    -- Neovim 0.13+ has its own folder browser. It opened the folder before neo-tree did,
    -- so its plain file list flashed on screen first.
    vim.g.loaded_nvim_dir_plugin = true

    vim.api.nvim_create_autocmd("BufEnter", {
      group = vim.api.nvim_create_augroup("user_neotree_directory", { clear = true }),
      callback = function(ev)
        if ev.file == "" or vim.fn.isdirectory(ev.file) == 0 then
          return
        end
        -- no lone "1" line number while the tree loads (local: files opened later keep theirs)
        vim.opt_local.number = false
        vim.opt_local.relativenumber = false
        -- keep netrw from listing the folder too (its remote editing, scp:// etc., still works)
        pcall(vim.api.nvim_clear_autocmds, { group = "FileExplorer" })
        require("neo-tree.setup.netrw").hijack() -- lazy-loads neo-tree
      end,
      desc = "Open folders with neo-tree",
    })
  end,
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
      -- the tree stays where you left it; <leader>fl jumps to the current file
      follow_current_file = { enabled = false },
      filtered_items = {
        hide_dotfiles = false,
        -- hidden until you press H, which toggles both of these (shown dimmed)
        hide_gitignored = true,
        hide_by_name = { ".git" },
        never_show = { ".DS_Store", "thumbs.db" },
      },
    },
  },
}
