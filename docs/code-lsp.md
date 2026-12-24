# Code: LSP, completion, editing

Language servers are installed with Mason and set up by LazyVim and the language extras (see [languages.md](languages.md)).
`<Space>cl` shows what's attached to the current buffer.

## Go to / understand code

| Key | Action |
|---|---|
| `gd` | Go to definition (opens a picker with preview if there's more than one) |
| `gr` | References |
| `gI` | Implementations |
| `gy` | Type definition |
| `gD` | Declaration (useful in C/C++: the header) |
| `K` | Hover docs. Press `K` again to jump into the float and scroll it |
| `gK` / `Ctrl-k` (insert) | Signature help |
| `gai` / `gao` | Incoming / outgoing calls (call hierarchy) |
| `]]` / `[[` | Next / previous reference of the symbol under the cursor (also `Alt-n` / `Alt-p`) |
| `<Space>ss` | Symbols in this file (functions, structs, …) |
| `<Space>sS` | Symbols in the whole workspace |
| `<Space>cs` | Symbols **side panel** (Trouble outline) |
| `<Space>cS` | References/definitions side panel (Trouble) |
| `Ctrl-o` / `Ctrl-i` | Go back / forward after a jump |

The function or class you're in stays pinned at the top of the window (treesitter-context). Toggle it with `<Space>ut`.

## Change code

| Key | Action |
|---|---|
| `<Space>cr` | Rename symbol, with a **live preview** of every occurrence as you type (inc-rename) |
| `<Space>ca` | Code actions (quick fixes, imports, refactors) |
| `<Space>cA` | Source actions (e.g. organize imports) |
| `<Space>cR` | Rename the **file** (and update imports where the LSP supports it). In Rust this is *Runnables* instead |
| `<Space>cf` | Format the buffer, or the selection in visual mode |
| `<Space>cc` / `<Space>cC` | Run / refresh code lens |

### Formatting & auto-save

- Files are **formatted on save** (conform.nvim), in the background: the file is saved at once, then saved again when formatting is done. If you type before that, the result is dropped and the next save formats again. Toggle with `<Space>uf` (globally) or `<Space>uF` (this buffer only).
- **Auto-save** is on. A file is saved 1 s after you leave insert mode, and right away when you switch buffers or the window loses focus. Saving also runs the formatter.
- `Ctrl-s` saves by hand from any mode.
- `:ConformInfo` shows which formatter runs for the current file.

## Diagnostics (errors and warnings)

The message is shown inline **on the current line only**, so other lines stay readable. The gutter signs show where problems are.

| Key | Action |
|---|---|
| `]d` / `[d` | Next / previous diagnostic |
| `]e` / `[e` | Next / previous **error** |
| `]w` / `[w` | Next / previous warning |
| `<Space>cd` | Show the full message in a float |
| `<Space>xx` | All diagnostics in the project (Trouble panel) |
| `<Space>xX` | Diagnostics in this buffer |
| `<Space>sd` / `<Space>sD` | Same thing in a picker |
| `<Space>ud` | Toggle diagnostics on/off |
| `<Space>uh` | Toggle inlay hints (types and parameter names). Off by default |

In the Trouble panel: `Enter` jumps there, `p` previews, `q` closes. `]q` / `[q` steps through items without opening the panel.

## Completion (blink.cmp)

The menu opens as you type.

| Key | Action |
|---|---|
| `Tab` / `Shift-Tab` | Next / previous item. With no menu open, `Tab` jumps **out of** brackets or quotes (tabout), or inserts a tab |
| `Enter` | Accept the selected item |
| `Ctrl-y` | Accept (always, even when `Enter` would make a new line) |
| `Ctrl-Space` | Open the menu / toggle the docs |
| `Ctrl-e` | Close the menu |
| `Ctrl-n` / `Ctrl-p` | Next / previous item (alternative to Tab) |
| `Ctrl-b` / `Ctrl-f` | Scroll the docs window |
| `Ctrl-k` | Signature help |

> Known gap: because `Tab` is bound to the menu and tabout, there's no key for jumping between snippet placeholders. If you start using snippets a lot, see [customizing.md](customizing.md#snippet-jumps).

## Text objects

Use them after an operator (`d`, `c`, `y`, `v`, …). `a` = around, `i` = inside.

| Object | Meaning | Example |
|---|---|---|
| `f` | function | `vaf` select the whole function, `cif` replace its body |
| `c` | class / struct | `dac` |
| `o` | block / loop / conditional | `vio` |
| `a` | argument | `cia` change one argument, `daa` delete it with its comma |
| `u` / `U` | function call | `diu` |
| `t` | HTML/XML tag | `cit` |
| `q` | any quote | `ciq` |
| `b` | any bracket | `dib` |
| `d` | number | `cid` |
| `e` | word part (camelCase / snake_case) | `cie` |
| `g` | entire buffer | `yag` copy the whole file |
| `h` | git hunk | `dih`, `vih` |

Add `n` / `l` to target the **next** / **last** one: `cinq` = change inside the next quotes.

**Move by structure:** `]f` / `[f` next/previous function start, `]c` / `[c` class, `]a` / `[a` argument. The uppercase versions (`]F`, …) go to the end.

## Surround (mini.surround)

All surround keys start with `gs`.

| Key | Action | Example |
|---|---|---|
| `gsa{motion}{char}` | Add | `gsaiw"` wraps the word in `"…"`. In visual mode: select, then `gsa)` |
| `gsd{char}` | Delete | `gsd"` removes the surrounding quotes |
| `gsr{old}{new}` | Replace | `gsr"'` turns `"x"` into `'x'` |
| `gsf` / `gsF` | Find the next / previous surrounding | |
| `gsh` | Highlight the surrounding | |

`f` as the char means a function call: `gsaiwf` asks for a name and gives `name(word)`. `t` means a tag.

## Comments

| Key | Action |
|---|---|
| `gcc` | Toggle comment on the line |
| `gc{motion}` / `gc` (visual) | Toggle on a range (`gcip` = paragraph) |
| `gco` / `gcO` | Add a comment below / above |

## Other handy editing keys

| Key | Action |
|---|---|
| `Alt-j` / `Alt-k` | Move the line or selection down / up |
| `<` / `>` (visual) | Indent and keep the selection |
| `<Space>su` | Undo tree (browse undo history with preview) |
| `<Space>s"` | Registers (clipboard history) |
| `<Space>uw` | Toggle line wrap |
| `<Space>us` | Toggle spell check |
| `<Space>ul` / `<Space>uL` | Toggle line numbers / relative numbers |
| `<Space>uC` | Pick a colorscheme with live preview. Your choice is remembered |
