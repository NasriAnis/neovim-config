# Customizing this config

## Layout

```
init.lua                    entry point: loads lazy.nvim and the config
lazyvim.json                which LazyVim extras are enabled (edit with :LazyExtras)
lazy-lock.json              exact plugin versions (commit it; :Lazy restore goes back to it)
lua/config/
  lazy.lua                  lazy.nvim setup (don't usually touch)
  options.lua               vim options (wrap, colorcolumn, …)
  keymaps.lua               your own keymaps
  autocmds.lua              autocommands: remember colorscheme, gitsigns colors
lua/util/colorscheme.lua    saves and restores the last colorscheme
lua/plugins/                one file per plugin (or group); every file here is loaded
  auto_save.lua             auto-save on InsertLeave / BufLeave / FocusLost
  blink.lua                 completion keys (Tab / S-Tab / Enter)
  bufferline.lua            buffer tabs: shown once a file is open, hidden on the dashboard / folder view
  colorscheme.lua           installed themes + default (vscode)
  git.lua                   Neogit, Diffview, gitsigns blame
  lsp-config.lua            LSP options: diagnostics, inlay hints, extra servers
  markview.lua              Markdown rendering
  neo-tree.lua              file tree: git letters, indent guides, which files to hide
  rustaceanvim.lua          Rust preferences on top of the rust extra
  snacks.lua                picker defaults (hidden files, gitignore)
  tabout.lua                Tab out of brackets/quotes
  vim-dispatch.lua          :Make / :Dispatch
docs/                       you are here
```

LazyVim's own defaults are worth a look when you wonder where a key comes from:
`<Space>sk` shows every keymap and where it's defined. The LazyVim sources are in `~/.local/share/nvim/lazy/LazyVim/lua/lazyvim/`.

## Common changes

### Add a keymap
In `lua/config/keymaps.lua`:
```lua
vim.keymap.set("n", "<leader>xy", function() ... end, { desc = "Shows in which-key" })
```
Always set `desc`, so the key shows up in which-key and `<Space>sk`.

### Remove or change a LazyVim keymap
```lua
vim.keymap.del("n", "<leader>gG")
```
For keymaps defined in a plugin spec, override the plugin's `keys`:
```lua
{ "folke/flash.nvim", keys = { { "s", false } } }   -- disable flash on `s`
```

### Add a plugin
Create `lua/plugins/<name>.lua`:
```lua
return {
  "author/plugin.nvim",
  event = "VeryLazy",        -- or cmd = "...", keys = {...}, ft = "..." so it loads lazily
  opts = {},                 -- passed to require("plugin").setup(opts)
}
```
Prefer a LazyVim extra (`:LazyExtras`) when one exists: it's maintained and already wired into the rest of the config.

### Change a plugin's options
Return a spec with the same name and only the options you want to change. LazyVim merges it with its own:
```lua
return { "folke/snacks.nvim", opts = { picker = { layout = { preset = "ivy" } } } }
```
Lists are **replaced**, not merged. To add to a list, use a function:
```lua
opts = function(_, opts) table.insert(opts.ensure_installed, "zig") end
```

### Disable a plugin
```lua
return { "folke/flash.nvim", enabled = false }
```

### Colorscheme
`<Space>uC` previews and applies a theme. The choice is saved to `~/.local/share/nvim/colorscheme.txt` and restored at startup.
`vscode` in `lua/plugins/colorscheme.lua` is only used when nothing is saved yet (or the saved theme was removed). To add a theme, add its repo to that file.

### Auto-save / format on save
- Turn off formatting on save: `<Space>uf`, or permanently with `vim.g.autoformat = false` in `options.lua`.
- Turn off auto-save for a session: `:ASToggle`. Permanently: delete `lua/plugins/auto_save.lua`.

### Snippet jumps
`Tab` is used for the completion menu and tabout, so nothing jumps between snippet placeholders. To add it, put this in `lua/plugins/blink.lua` under `keymap`:
```lua
["<C-l>"] = { "snippet_forward", "fallback" },
["<C-h>"] = { "snippet_backward", "fallback" },
```
(In insert mode `Ctrl-h` normally deletes a character; pick other keys if you use that.)

### Make search include gitignored files again
In `lua/plugins/snacks.lua`, add `ignored = true` to `files` and/or `grep`. Or, per search, press `Alt-i` in the picker.

## Updating

1. `:Lazy` → `U` to update plugins. If something breaks, `:Lazy restore` goes back to the versions in `lazy-lock.json`.
2. `:Mason` → `U` to update servers and tools.
3. Commit `lazy-lock.json` when everything works.
4. `<Space>L` shows what changed in LazyVim.

## Extras worth knowing about (not enabled)

Turn them on in `:LazyExtras` when you need them:

| Extra | What it adds |
|---|---|
| `dap.core` | Debugger (breakpoints, step, inspect variables). Rust, Python and C++ debugging hook into it |
| `test.core` | Run tests from the editor (neotest) |
| `editor.outline` | A dedicated symbols outline panel |
| `editor.harpoon2` | Pin a few files and jump to them with one key |
| `editor.refactoring` | Extract function/variable and other refactors |
| `util.octo` | Full GitHub PR reviews inside Neovim |
| `lang.typescript`, `lang.go`, `lang.docker`, `lang.yaml`, … | More languages |
| `ai.claudecode`, `ai.sidekick`, `ai.copilot` | AI assistants |
