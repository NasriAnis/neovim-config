return {
  "neovim/nvim-lspconfig",
  opts = {
    inlay_hints = { enabled = false }, -- toggle with <leader>uh
    -- Zed-style: show the diagnostic message only on the current line
    diagnostics = {
      virtual_text = { current_line = true },
    },
    -- clangd is configured by the lang.clangd extra. To add flags, set the full cmd here, e.g.:
    -- servers = {
    --   clangd = {
    --     cmd = { "clangd", "--background-index", "--clang-tidy",
    --       "--query-driver=/home/anis/.espressif/tools/xtensa-esp-elf/**" },
    --   },
    -- },
  },
}
