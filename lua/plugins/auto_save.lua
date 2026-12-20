return {
  "okuuva/auto-save.nvim",
  event = { "InsertLeave", "BufLeave", "FocusLost" },
  opts = {
    debounce_delay = 1000,
    trigger_events = {
      immediate_save = { "BufLeave", "FocusLost" },
      -- no TextChanged: saving (and format-on-save) while editing in
      -- normal mode made code jump around under the cursor
      defer_save = { "InsertLeave" },
    },
  },
}
