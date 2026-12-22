return {
  "okuuva/auto-save.nvim",
  event = { "InsertLeave", "BufLeave", "FocusLost" },
  opts = {
    debounce_delay = 1000,
    -- real files only. Special buffers such as the harpoon menu treat a save as a command:
    -- auto-saving that menu while it closed made harpoon error.
    condition = function(buf)
      return vim.bo[buf].buftype == ""
    end,
    trigger_events = {
      immediate_save = { "BufLeave", "FocusLost" },
      -- no TextChanged: saving (and format-on-save) while editing in
      -- normal mode made code jump around under the cursor
      defer_save = { "InsertLeave" },
    },
  },
}
