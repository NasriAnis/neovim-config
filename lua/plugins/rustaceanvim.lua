-- Base setup comes from the lazyvim.plugins.extras.lang.rust extra.
-- This only layers personal preferences on top of it.
return {
  "mrcjkb/rustaceanvim",
  opts = function(_, opts)
    opts.tools = vim.tbl_deep_extend("force", opts.tools or {}, {
      hover_actions = { auto_focus = true },
    })

    opts.server = opts.server or {}
    opts.server.default_settings = vim.tbl_deep_extend("force", opts.server.default_settings or {}, {
      ["rust-analyzer"] = {
        checkOnSave = true,
        check = { command = "clippy" },
      },
    })

    local extra_on_attach = opts.server.on_attach
    opts.server.on_attach = function(client, bufnr)
      if extra_on_attach then
        extra_on_attach(client, bufnr)
      end
      local map = function(lhs, rhs, desc)
        vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
      end
      map("<leader>ca", function() vim.cmd.RustLsp("codeAction") end, "Rust Code Action")
      map("K", function() vim.cmd.RustLsp({ "hover", "actions" }) end, "Hover Actions")
      map("<leader>cR", function() vim.cmd.RustLsp("runnables") end, "Runnables")
      map("<leader>cE", function() vim.cmd.RustLsp("expandMacro") end, "Expand Macro")
      map("<leader>cp", function() vim.cmd.RustLsp("parentModule") end, "Parent Module")
    end
  end,
}
