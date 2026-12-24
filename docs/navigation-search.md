# Navigation & search

Pickers come from **snacks.nvim**. Every list below opens the same kind of fuzzy finder, so the picker keys at the bottom work everywhere.

> "Root dir" means the project root (detected from LSP or `.git`). The uppercase variants (`<Space>fF`, `<Space>sG`, …) use the **current working directory** instead.

## Finding files

| Key | Action |
|---|---|
| `<Space><Space>` / `<Space>ff` | Find files (root) |
| `<Space>fF` | Find files (cwd) |
| `<Space>fg` | Git-tracked files only |
| `<Space>fr` / `<Space>fR` | Recent files (everywhere / this project) |
| `<Space>,` / `<Space>fb` | Open buffers |
| `<Space>fc` | Files in this Neovim config |
| `<Space>fd` / `<Space>fD` | These docs: browse the files / search their text (from any project) |
| `<Space>fp` | Projects (recently used directories) |
| `<Space>fn` | New empty file |

Dotfiles **are** shown. Files ignored by `.gitignore` (`node_modules`, `target/`, …) are **not**. Press `Alt-i` inside the picker to include them for this search.

## Searching text

| Key | Action |
|---|---|
| `<Space>/` / `<Space>sg` | Live grep in project (root) |
| `<Space>sG` | Live grep (cwd) |
| `<Space>sw` / `<Space>sW` | Grep the word under the cursor or the visual selection |
| `<Space>sb` | Fuzzy search lines in the current buffer |
| `<Space>sB` | Grep in open buffers |
| `<Space>sR` | **Resume** the last picker exactly where you left it |
| `<Space>st` / `<Space>sT` | TODO / FIXME comments |
| `]t` / `[t` | Next / previous TODO comment |

### Project-wide search & replace (grug-far)

`<Space>sr` opens a search & replace buffer (in visual mode, the selection is prefilled).

1. Type the search term on the first line, the replacement on the second. Results update live.
2. Optional: fill in the files filter (e.g. `*.rs` or `src/**`) and flags (e.g. `--fixed-strings`, `-i`).
3. Look through the results. You can edit or delete result lines to exclude them.
4. Replace everything with `<localleader>r` (that is `\r`). Press `g?` for all keys.

Single file instead: `:%s/old/new/gc` (`c` asks for each match).

## Pinned files (harpoon)

Pin the few files you're working on and jump straight to them. Pins are saved per working directory.

| Key | Action |
|---|---|
| `<Space>H` | Pin the current file |
| `<Space>1` … `<Space>9` | Jump to pinned file 1 … 9 |
| `<Space>h` | Show the pins. Edit the list like text: `dd` unpins, move lines to reorder. `q` closes |

## Yank history (yanky)

| Key | Action |
|---|---|
| `<Space>p` | Pick from everything you've copied; `Enter` pastes it |
| `[y` / `]y` | Right after pasting: swap the pasted text for an older / newer yank |
| `]p` / `[p` | Paste below / above, matching the indentation |
| `>p` / `<p` | Paste below and indent right / left |

## Jumping around (flash)

| Key | Action |
|---|---|
| `s` + 2 chars | Labels appear on matches; press the label to jump there. Works in visual and operator mode (`ds`, `ys`, …) |
| `S` | Select a treesitter node (function, block, argument…) by label |
| `Ctrl-Space` | Expand the selection to the next syntax node; `Backspace` shrinks it |
| `r` (after an operator) | "Remote" action, e.g. `yr` + jump + motion yanks something without moving |
| `f` / `t` / `F` / `T` | Enhanced: press `f` again to go to the next match |
| `/` then `Ctrl-s` | Toggle flash labels during a normal search |
| `Ctrl-o` / `Ctrl-i` | Jump back / forward (jumplist). `<Space>sj` lists jumps |
| `<Space>sm` | Marks |

## File explorer (neo-tree)

`<Space>e` (project root) / `<Space>E` (cwd) toggles the file tree on the left. It stays open and stays where you left it while you move between files.

`<Space>fl` **locates the current file**: it opens the tree if needed, unfolds the folders and highlights the file. Your cursor stays in the file.

When you open a folder (`nvim .` or `nvim ~/project`), the tree opens **full screen**. Opening a file replaces it with the file; after that `<Space>e` gives you the normal sidebar. The buffer tabs at the top only appear once a file is open.

- File names are colored by git status, with a letter on the right: `M` modified, `U` untracked, `A` added, `D` deleted, `R` renamed, `!` conflict.
- Errors and warnings show as icons next to the file.
- Dotfiles are shown. Gitignored files and `.git` are hidden; `H` shows them (dimmed) and hides them again.

`<Space>ge` opens a tree of only the **changed files**. `<Space>be` opens a tree of the **open buffers**.

| Key in the tree | Action |
|---|---|
| `Enter` / `l` | Open the file, or expand/collapse the folder |
| `h` / `C` | Collapse the folder |
| `z` | Collapse everything |
| `s` / `S` / `t` | Open in vertical split / horizontal split / new tab |
| `P` | Toggle the preview of the file under the cursor |
| `a` | New file. End the name with `/` to make a folder; `a/b/c.txt` creates the folders too |
| `A` | New folder |
| `r` | Rename |
| `d` | Delete |
| `y` / `x` / `p` | Copy / cut / paste files |
| `c` / `m` | Copy / move to a path you type |
| `Y` | Copy the file's path to the system clipboard |
| `O` | Open with the system app |
| `/` | Fuzzy-find a file in the tree |
| `H` | Show/hide hidden items (gitignored files and `.git`) |
| `]g` / `[g` | Next / previous file with git changes |
| `.` / `Backspace` | Make the folder under the cursor the root / go up one level |
| `R` | Refresh |
| `q` | Close |
| `?` | **Help: every key** |

In the changed-files tree (`<Space>ge`): `ga` stages the file, `gu` unstages it, `gr` reverts it, `gc` commits, `gp` pushes.

## Picker keys (work in every picker)

| Key | Action |
|---|---|
| `Ctrl-j` / `Ctrl-k` (or `Ctrl-n` / `Ctrl-p`) | Move down / up |
| `Enter` | Open |
| `Ctrl-v` / `Ctrl-s` / `Ctrl-t` | Open in vertical split / horizontal split / new tab |
| `Tab` / `Shift-Tab` | Multi-select |
| `Ctrl-q` | Send results (or selection) to the quickfix list |
| `Ctrl-f` / `Ctrl-b` | Scroll the preview |
| `Alt-h` / `Alt-i` | Toggle hidden / ignored files |
| `Alt-r` | Toggle regex |
| `Alt-p` | Toggle preview |
| `Alt-m` | Maximize |
| `Ctrl-g` | (grep) Switch between live grep and fuzzy filtering of the current results |
| `Esc` | Go to normal mode in the list (then `j/k`, `q` to close). `Esc` again closes |
| `?` | Show all picker keys |

**Quickfix workflow:** grep → `Ctrl-q` → `<Space>xQ` (Trouble view) or `]q` / `[q` to step through matches. You can run a command on every match: `:cdo s/foo/bar/ | update`.

## Buffers (the tabs at the top)

| Key | Action |
|---|---|
| `Shift-h` / `Shift-l` | Previous / next buffer |
| `]B` / `[B` | Move the buffer right / left in the bar |
| `<Space>bb` or ``<Space>` `` | Toggle between the two most recent buffers |
| `<Space>bj` | Pick a buffer by letter |
| `<Space>bd` | Close buffer (keeps the window layout) |
| `<Space>bo` | Close all other buffers |
| `<Space>bp` / `<Space>bP` | Pin buffer / close all unpinned |
| `<Space>bl` / `<Space>br` | Close buffers to the left / right |

## Windows & tabs

| Key | Action |
|---|---|
| `<Space>\|` / `<Space>-` | Split right / below |
| `Ctrl-h/j/k/l` | Move between windows (also works from the terminal) |
| `Ctrl-arrows` | Resize |
| `<Space>wd` | Close window |
| `<Space>wm` | Zoom / unzoom the window |
| `<Space>uz` | Zen mode |
| `<Space><Tab><Tab>` | New tab (a tab is a separate *layout*, not a file) |
| `<Space><Tab>]` / `<Space><Tab>[` | Next / previous tab |
| `<Space><Tab>d` | Close tab |

## Terminals

Terminals open full screen, and your windows are untouched when you go back. The bar at the top lists the terminals (click one to switch): `⠋` (spinning) running, `✓` finished, `✗` failed.
While you are in the code, a widget in the status line shows the open terminals: a number for an idle one, a spinner and the command for a running one, and `✓` / `✗` for one that ended, until you look at it. Click a terminal to go to it. Commands longer than 3 s also send a notification (a desktop one when Neovim isn't focused).

| Key | Action |
|---|---|
| `Ctrl-/` or `<Space>tt` | Go to the terminals / back to the code |
| `<Space>tn` or `<Space>ft` / `<Space>fT` | New terminal at the project root / cwd |
| `Alt-1` … `Alt-9` | Go to that terminal, from anywhere |
| `Alt-h` / `Alt-l` | (in a terminal) Previous / next terminal |
| `Alt-n` | (in a terminal) New terminal |
| `Alt-f` | (in a terminal) Switch between full screen and a panel at the bottom |
| `<Space>tl` | List the terminals |
| `<Space>tr` / `<Space>tx` | Rename / close the current terminal |
| `Ctrl-h/j/k/l` | (bottom panel only) Move to another window. In full screen the shell gets them (`Ctrl-l` clears) |
| `Esc Esc` | (in a terminal) Normal mode, to scroll or copy. `i` types again, `q` goes back to the code |

### AI agents

Terminals running an agent (`claude`, `opencode`, `codex`, …) get a robot icon, and the spinner follows the agent's work, not the open program:

| Widget | Meaning |
|---|---|
| `2 󰚩` | open, waiting for your next message |
| `2 󰚩 ⠹ claude` | thinking or working |
| `2 󰚩 ? claude needs you` | asking a question or for permission. You get a notification right away |
| `2 󰚩 ✓ claude` | done, until you look at it. You get a notification if it worked for 3 s or more |

Agents report this themselves (OSC 7501, or an OSC 9;4 progress bar). For those that don't, output on the screen counts as work. To add an agent, add its command name to `agents` in the `opts` of `lua/plugins/terminals.lua`.

Claude scrolls 3 lines per tick here instead of 1. Change `CLAUDE_CODE_SCROLL_SPEED` in `lua/plugins/terminals.lua` (1 to 20).

`nvim +Term` starts Neovim in a terminal. A file opened from a full-screen terminal shows up in your code windows.

`<Space>qq` asks before quitting while a command is running. Plain `:qa` doesn't: it stops the command.

## Sessions & scratch

| Key | Action |
|---|---|
| `<Space>qs` | Restore the session for this directory (open files, splits) |
| `<Space>ql` | Restore the last session |
| `<Space>qS` | Pick a session |
| `<Space>qd` | Don't save a session on exit |
| `<Space>qq` | Quit everything |
| `<Space>.` | Scratch buffer (persistent notes per project) |
| `<Space>n` | Notification history |
