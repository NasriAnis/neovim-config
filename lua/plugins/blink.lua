return {
  "saghen/blink.cmp",
  opts = {
    -- completion = {
    --   menu = { auto_show = false },
    --   ghost_text = { enabled = false },
    -- },
    keymap = {
      preset = "default",
      ["<Tab>"] = { "select_next", "fallback" },
      ["<S-Tab>"] = { "select_prev", "fallback" },
      ["<CR>"] = { "accept", "fallback" },
    },
  },
}

