local M = {}

local data_file = vim.fn.stdpath("data") .. "/colorscheme.txt"

--- Persist a colorscheme name to disk
function M.save(name)
  local f = io.open(data_file, "w")
  if f then
    f:write(name)
    f:close()
  end
end

--- Read the persisted colorscheme name, if any
function M.load()
  local f = io.open(data_file, "r")
  if f then
    local name = f:read("*all")
    f:close()
    name = name:gsub("%s+$", "")
    return name ~= "" and name or nil
  end
  return nil
end

--- Apply the saved colorscheme, or `default` if none is saved or it fails to load.
--- Used as LazyVim's `colorscheme` option (see plugins/colorscheme.lua), so the saved
--- theme is the *first* one applied at startup and the default never overwrites it.
function M.apply(default)
  local name = M.load()
  if name and name ~= default then
    if pcall(vim.cmd.colorscheme, name) then
      return
    end
    vim.notify("Saved colorscheme '" .. name .. "' not found, using " .. default, vim.log.levels.WARN)
  end
  vim.cmd.colorscheme(default)
end

return M
