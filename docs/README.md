# Neovim config — user guide

This is a [LazyVim](https://www.lazyvim.org) config with a few personal additions.
These docs explain how to *use* it day to day.

`<leader>` is **Space**. `<localleader>` is **\\**.

## Read in this order

1. [zed-cheatsheet.md](zed-cheatsheet.md): "I know how to do X in Zed, what is it here?"
2. [navigation-search.md](navigation-search.md): files, grep, search & replace, the file explorer, buffers, windows, terminal, sessions
3. [code-lsp.md](code-lsp.md): go to definition, references, rename, code actions, diagnostics, completion, text objects, surround
4. [git.md](git.md): Neogit, Diffview, hunks, blame, GitHub PRs and issues, and step-by-step workflows
5. [languages.md](languages.md): Rust, Python, C/C++, JSON/TOML, Markdown
6. [customizing.md](customizing.md): how this config is laid out and how to change it

## The 5 things that make everything discoverable

| Key / command | What it does |
|---|---|
| `<Space>` then **wait** | which-key pops up and lists every key that follows. Keep pressing to drill into groups (`<Space>g` = git, `<Space>s` = search, `<Space>c` = code, …). |
| `<Space>sk` | Search **all keymaps** by name. ("How do I stage a hunk?" → type `stage`.) |
| `<Space>sC` | Search **all commands**. This is the closest thing to a command palette. |
| `<Space>sh` | Search Neovim help pages. |
| `<Space>fd` / `<Space>fD` | Browse / search **these docs** from any project. |
| `?` inside a picker / `g?` in Diffview / `?` in Neogit | Shows the keys for that window. |

## Key groups at a glance

| Prefix | Group |
|---|---|
| `<Space>f` | **f**ind / files |
| `<Space>s` | **s**earch (grep, symbols, keymaps, help, …) |
| `<Space>c` | **c**ode (LSP actions, format, rename, Mason) |
| `<Space>g` | **g**it (`gh` = hunks, `gv` = diffview) |
| `<Space>m` | **m**ake / compile, see [languages.md](languages.md) |
| `<Space>t` | **t**erminals, see [navigation-search.md](navigation-search.md#terminals) |
| `<Space>x` | diagnostics / quickfi**x** (Trouble) |
| `<Space>b` | **b**uffers |
| `<Space>w` | **w**indows |
| `<Space>u` | **u**i toggles (wrap, inlay hints, format-on-save, …) |
| `<Space>q` | **q**uit / sessions |
| `<Space>d` | **d**ebug (when a debugger is set up) |
| `<Space><Tab>` | tabs |
| `g…` | goto (`gd`, `gr`, `gI`, `gy`, `gD`) |
| `]…` / `[…` | next / previous (`]d` diagnostic, `]h` git hunk, `]f` function, `]q` quickfix, …) |

## Maintenance commands

| Command | Use it for |
|---|---|
| `:Lazy` (`<Space>l`) | Plugin manager: `U` update, `S` sync, `X` clean unused, `C` check. |
| `:LazyExtras` | Turn LazyVim extras on and off (press `x` on a line). Saved to `lazyvim.json`. |
| `:Mason` (`<Space>cm`) | Install/update LSP servers, formatters, linters, debuggers. |
| `:LspInfo` (`<Space>cl`) | Which language servers are attached to the current file. |
| `:ConformInfo` | Which formatter runs for the current file. |
| `:checkhealth lazyvim` | Diagnose missing tools (ripgrep, fd, lazygit, a C compiler for treesitter, …). |
| `<Space>L` | LazyVim changelog. Worth skimming after updates. |

## External tools this config expects

`git`, `ripgrep` (`rg`), `fd`, a C compiler (for treesitter parsers), and a Nerd Font in your terminal.
Optional: `gh` (GitHub CLI) for the PR and issue pickers, and `lazygit` for `<Space>gG`.
