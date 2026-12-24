-- Format on save without blocking the editor: the file is written at once, formatted in the
-- background, then written again if the formatter changed something. If you edit the buffer
-- before the result arrives, it is dropped and the next save formats again.
-- When quitting (:wq, ZZ, …) formatting runs before the write, as LazyVim does by default.
local M = {}

local pending = 0
local quitting = false
local rewriting = {} ---@type table<integer, boolean>

local function format_async(buf)
  if rewriting[buf] or vim.bo[buf].buftype ~= "" or not LazyVim.format.enabled(buf) then
    return
  end
  pending = pending + 1
  local finished = false
  local function done(_, did_edit)
    if finished then
      return
    end
    finished = true
    pending = pending - 1
    if did_edit and vim.api.nvim_buf_is_valid(buf) then
      rewriting[buf] = true
      pcall(vim.api.nvim_buf_call, buf, function()
        vim.cmd("silent! lockmarks update")
      end)
      rewriting[buf] = nil
    end
  end
  local ok, err = pcall(function()
    require("conform").format({ bufnr = buf, async = true, lsp_format = "fallback" }, done)
  end)
  if not ok then
    done()
    vim.notify("Format failed: " .. tostring(err), vim.log.levels.WARN)
  end
end

--- Replace LazyVim's blocking format-on-save hook
function M.setup()
  local group = vim.api.nvim_create_augroup("LazyFormat", { clear = true })

  vim.api.nvim_create_autocmd("QuitPre", {
    group = group,
    callback = function()
      quitting = true
      vim.schedule(function()
        quitting = false -- still here: only a window was closed, or the quit was refused
      end)
      if pending > 0 then
        vim.wait(1000, function()
          return pending == 0
        end, 5)
      end
    end,
    desc = "Finish background formatting before quitting",
  })

  vim.api.nvim_create_autocmd("BufWritePre", {
    group = group,
    callback = function(ev)
      if quitting and not rewriting[ev.buf] then
        LazyVim.format({ buf = ev.buf })
      end
    end,
    desc = "Format before the last write",
  })

  vim.api.nvim_create_autocmd("BufWritePost", {
    group = group,
    nested = true, -- so the second write also reaches the LSP, gitsigns and linters
    callback = function(ev)
      if not quitting then
        format_async(ev.buf)
      end
    end,
    desc = "Format in the background after saving",
  })
end

return M
