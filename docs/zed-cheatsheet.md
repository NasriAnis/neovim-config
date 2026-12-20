# Coming from Zed

`<Space>` is the leader. Zed shortcuts are shown with their default Linux bindings.

## Files and search

| In Zed | Here |
|---|---|
| File finder (`Ctrl-P`) | `<Space><Space>` |
| Recent files | `<Space>fr` |
| Switch between open files | `<Space>,` (picker), `Shift-h` / `Shift-l` (prev/next tab in the bufferline) |
| Toggle project panel | `<Space>e` (neo-tree) |
| Reveal current file in panel | Automatic: the tree follows the current file |
| New file / rename / delete in panel | `a` / `r` / `d` in the tree (`?` lists all keys) |
| Project search (`Ctrl-Shift-F`) | `<Space>/` |
| Search word under cursor in project | `<Space>sw` (also works on a visual selection) |
| Project find & replace | `<Space>sr` (grug-far) |
| Find in file (`Ctrl-F`) | `/` (or `<Space>sb` for a fuzzy line picker) |
| Re-open the last search | `<Space>sR` |
| Command palette (`Ctrl-Shift-P`) | `<Space>sC` (commands), `<Space>sk` (keymaps) |

## Code navigation

| In Zed | Here |
|---|---|
| Go to definition (`F12`) | `gd` |
| Find all references (`Alt-Shift-F12`) | `gr` |
| Go to implementation | `gI` |
| Go to type definition | `gy` |
| Peek definition | `gd` opens a picker with a **preview** when there are several results. For a single result use `K` (hover) to read docs without jumping. |
| Go back / forward | `Ctrl-o` / `Ctrl-i` (jumplist) |
| Symbols in file (`Ctrl-Shift-O`) | `<Space>ss` |
| Symbols in project (`Ctrl-T`) | `<Space>sS` |
| Outline panel | `<Space>cs` (Trouble symbols side panel) |
| Sticky scroll (function header at top) | On by default (treesitter-context). Toggle with `<Space>ut`. |
| Jump to next/previous use of the symbol | `]]` / `[[` |
| Call hierarchy | `gai` (incoming calls), `gao` (outgoing calls) |
| Go to line (`Ctrl-G`) | `:123` or `123G` |
| Jump anywhere on screen | `s` + 2 characters (flash) |

## Editing

| In Zed | Here |
|---|---|
| Rename symbol (`F2`) | `<Space>cr` (live preview while you type) |
| Code actions (`Ctrl-.`) | `<Space>ca` |
| Format | `<Space>cf` (also runs on every save; toggle with `<Space>uf`) |
| Toggle comment (`Ctrl-/`) | `gcc` (line), `gc` + motion, or `gc` in visual mode |
| Move line up/down (`Alt-↑/↓`) | `Alt-k` / `Alt-j` (works in visual mode too) |
| Select more / expand selection | `Ctrl-Space` repeatedly (treesitter incremental selection), `Backspace` to shrink |
| Multi-cursor rename of a word | `<Space>cr` (LSP), or `*` then `cgn` then `.` to repeat |
| Save | `Ctrl-s` (auto-save is also on) |
| Undo history | `<Space>su` |

## Diagnostics

| In Zed | Here |
|---|---|
| Problems panel (`Ctrl-Shift-M`) | `<Space>xx` (project) / `<Space>xX` (this file) |
| Next/previous problem (`F8`) | `]d` / `[d`. Errors only: `]e` / `[e` |
| Show the message under the cursor | Shown inline on the current line automatically; `<Space>cd` opens a float |
| Inline hints | `<Space>uh` toggles inlay hints |

## Git

| In Zed | Here |
|---|---|
| Git panel | `<Space>ge` (changed files as a tree), `<Space>gs` (picker: `Tab` stages a file) or `<Space>gg` (Neogit, the full git UI) |
| View the diff of all changes | `<Space>gvo` (Diffview) |
| Diff the branch vs main/master | `<Space>gvm` |
| Next/previous change in the file | `]h` / `[h` |
| Expand a hunk inline | `<Space>ghp` |
| Stage / revert a hunk | `<Space>ghs` / `<Space>ghr` |
| Inline blame | Always on for the current line. Full blame: `<Space>ghB`. Commit for this line: `<Space>gb` |
| Open file on GitHub | `<Space>gB` |
| File history | `<Space>gvf` |
| Branches | `<Space>gg`, then `b` |

## Terminal and layout

| In Zed | Here |
|---|---|
| Toggle terminal (``Ctrl-` ``) | `Ctrl-/` |
| Split right / down | `<Space>\|` / `<Space>-` |
| Move between splits | `Ctrl-h/j/k/l` |
| Zoom the current pane | `<Space>wm` |
| Zen mode | `<Space>uz` |
| Close file | `<Space>bd` |
| Close other files | `<Space>bo` |
| Restore last session | `<Space>qs` |
