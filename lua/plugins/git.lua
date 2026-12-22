-- Branch picker preview: one line per commit (hash, age, message). Snacks' own version comes
-- out as raw wrapped text with its default diff style.
local log_ns = vim.api.nvim_create_namespace("user_branch_log")

local function branch_log(ctx)
  local item, buf = ctx.item, ctx.preview:scratch()
  ctx.preview:set_title(item.branch or "detached HEAD")
  Snacks.util.wo(ctx.win, { wrap = false })
  local cmd = { "git", "--no-pager", "log", "-n", "200", "--no-show-signature", "--color=never" }
  vim.list_extend(cmd, { "--format=%h%x09%cr%x09%s", item.commit or "HEAD", "--" })
  vim.system(cmd, { cwd = item.cwd or ctx.picker.opts.cwd, text = true }, function(out)
    vim.schedule(function()
      if not vim.api.nvim_buf_is_valid(buf) then
        return -- moved on to another branch meanwhile
      end
      local lines = {}
      for line in vim.gsplit(vim.trim(out.code == 0 and out.stdout or out.stderr), "\n") do
        local hash, age, msg = line:match("^(%S+)\t([^\t]*)\t(.*)$")
        if hash then
          lines[#lines + 1] = {
            { hash .. "  ", "SnacksPickerGitCommit" },
            { ("%-14s  "):format(age), "SnacksPickerGitDate" },
            { msg },
          }
        else
          lines[#lines + 1] = { { line } }
        end
      end
      Snacks.picker.highlight.render(buf, log_ns, lines)
    end)
  end)
end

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
    opts = { picker = { sources = { git_branches = { preview = branch_log } } } },
  },

  {
    "folke/which-key.nvim",
    opts = { spec = { { "<leader>gv", group = "diffview" } } },
  },
}
