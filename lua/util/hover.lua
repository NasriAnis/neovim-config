-- Make the first `K` as quick as the next ones. Everything the hover window needs is normally
-- loaded on the first press; here it is loaded in small steps while you are idle.
local M = {}

local installed = false

-- clangd marks its code snippets as C++ even in C files. Coloring them meant compiling the big
-- C++ highlight query (~200 ms) on the first hover; the C one is already loaded.
local function use_c_in_c_files()
  local hover = require("noice.lsp.hover")
  local on_hover = hover.on_hover
  hover.on_hover = function(err, result, ctx, ...)
    local contents = type(result) == "table" and result.contents
    if type(contents) == "table" and type(contents.value) == "string" and vim.bo[ctx.bufnr].filetype == "c" then
      contents.value = contents.value:gsub("```cpp\n", "```c\n")
    end
    return on_hover(err, result, ctx, ...)
  end
end

local steps = {
  function() require("nui.popup") end,
  function() require("noice.lsp.docs") end,
  function() require("noice.lsp.format") end,
  function() require("noice.text.treesitter").get_query("markdown_inline") end,
  function() require("noice.view.scrollbar") end,
}

local function warm(i)
  if steps[i] then
    pcall(steps[i])
    vim.defer_fn(function()
      warm(i + 1)
    end, 30)
  end
end

function M.setup()
  vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("user_hover", { clear = true }),
    callback = function()
      if installed then
        return
      end
      installed = true
      vim.defer_fn(function()
        if pcall(use_c_in_c_files) then
          warm(1)
        end
      end, 200)
    end,
    desc = "Preload the hover window",
  })
end

return M
