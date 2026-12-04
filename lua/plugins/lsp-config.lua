-- return {
--   "neovim/nvim-lspconfig",
--   opts = {
--     inlay_hints = {
--       enabled = false,
--       exclude = {},
--     },
--   },
-- }
return {
  "neovim/nvim-lspconfig",
  opts = {
    inlay_hints = {
      enabled = false,
      exclude = {},
    },
    servers = {
      clangd = {
        cmd = {
          "clangd",
          "--background-index",
          -- "--query-driver=/home/anis/.espressif/tools/xtensa-esp-elf/**",
        },
      },
    },
  },
}
