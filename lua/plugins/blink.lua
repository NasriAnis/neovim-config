return {
  "saghen/blink.cmp",
  opts = {
    completion = {
      documentation = { auto_show_delay_ms = 50 }, -- LazyVim: 200
    },
    keymap = {
      preset = "default",
      ["<Tab>"] = { "select_next", "fallback" },
      ["<S-Tab>"] = { "select_prev", "fallback" },
      ["<CR>"] = { "accept", "fallback" },
    },
  },
}
