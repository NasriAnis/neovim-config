# Git

There are 5 tools here, each for a different job:

| Tool | Use it for | Entry |
|---|---|---|
| **gitsigns** | Changes in the file you're editing: signs in the gutter, hunks, inline blame | `]h`, `<Space>gh…` |
| **neo-tree** | Changed files as a tree: stage, revert, commit, push with one key | `<Space>ge` |
| **snacks git pickers** | Quick lists: status, changed hunks, log, stash, PRs, issues | `<Space>gs`, `<Space>gd`, `<Space>gl`, … |
| **Neogit** | Full git UI (like Zed's git panel or Magit): stage, commit, push, pull, branch, rebase, stash | `<Space>gg` |
| **Diffview** | Side-by-side diffs of the whole repo, file history, resolving merge conflicts | `<Space>gv…` |

## In the current file (gitsigns)

The gutter shows added / changed / deleted lines. **Blame for the current line** shows as faded text at the end of the line.

| Key | Action |
|---|---|
| `]h` / `[h` | Next / previous hunk (in diff mode: next/previous change) |
| `]H` / `[H` | Last / first hunk |
| `<Space>ghp` | Preview the hunk inline (shows what was removed) |
| `<Space>ghs` | Stage the hunk (in visual mode: only the selected lines) |
| `<Space>ghr` | Reset (discard) the hunk (in visual mode: only the selected lines) |
| `<Space>ghS` | Stage the whole file |
| `<Space>ghR` | Reset the whole file |
| `<Space>ghu` | Undo the last stage |
| `<Space>ghb` | Full blame for this line (commit message, author, date) |
| `<Space>ghB` | Blame the whole buffer (side panel) |
| `<Space>ghd` / `<Space>ghD` | Diff this file against the index / the last commit |
| `ih` | Hunk text object: `vih` selects it, `dih` deletes it |
| `<Space>uG` | Toggle the git signs |

## Quick git pickers (snacks)

| Key | Action |
|---|---|
| `<Space>gs` | **Status**: changed files with a diff preview. `Tab` = stage/unstage, `Ctrl-r` = restore, `Enter` = open |
| `<Space>gd` | All changed **hunks** in the repo, with preview. `Tab` stages a hunk |
| `<Space>gD` | Hunks compared with `origin` (what you haven't pushed) |
| `<Space>gl` / `<Space>gL` | Commit log (root / cwd) |
| `<Space>gf` | History of the current file |
| `<Space>gb` | Commits that touched the current line |
| `<Space>gc` | **Branches** (local): `Enter` switches, `Ctrl-a` creates one from the name you typed, `Ctrl-x` deletes |
| `<Space>gS` | Stashes |
| `<Space>gB` | Open the file or selection on GitHub/GitLab in the browser |
| `<Space>gY` | Copy that URL instead |

### GitHub (needs the `gh` CLI, logged in with `gh auth login`)

| Key | Action |
|---|---|
| `<Space>gp` / `<Space>gP` | Pull requests (open / all) |
| `<Space>gi` / `<Space>gI` | Issues (open / all) |

You can type in these pickers to search live on GitHub, and the preview shows the description and comments.

- `Enter` opens an **actions menu** for the PR or issue: open it in a buffer, comment, react, edit, label, close/reopen. For PRs it also has checkout, view the diff, comment on diff lines, start/submit a review, approve, request changes, merge/squash/rebase, mark draft/ready, update the branch.
- `Alt-b` opens it in the browser. `Ctrl-y` copies the URL.

**Inside an opened PR/issue buffer:** `Enter` actions menu, `a` add a comment, `i` edit, `c` close, `o` reopen. Comments open in a small Markdown editor; press `Ctrl-s` to post.

## Neogit (`<Space>gg`)

Opens in its own tab. Each key either acts on the item under the cursor or opens a **popup** that lists its options. You don't need to memorize the popups: press the key and read.

| Key | Action |
|---|---|
| `Tab` | Expand / collapse a file or section (shows the diff inline) |
| `s` / `u` | Stage / unstage the file or hunk under the cursor (or the selected lines in visual mode) |
| `S` | Stage all unstaged changes |
| `Ctrl-s` | Stage everything |
| `x` | Discard the change under the cursor |
| `Enter` | Open the file |
| `c` | **Commit** popup → `c` commit, `a` amend, `e` extend (amend without editing the message), `w` reword |
| `P` | **Push** popup → `p` to the push remote, `u` to upstream |
| `p` | **Pull** popup |
| `f` | Fetch popup |
| `b` | **Branch** popup → `b` checkout, `c` create & checkout, `m` rename, `D` delete |
| `l` | Log popup → `l` log of the current branch |
| `Z` | Stash popup |
| `r` / `m` | Rebase / merge popups |
| `d` | Diff popup (opens Diffview) |
| `X` | Reset popup |
| `A` | Cherry-pick popup |
| `?` | **Help: every key** |
| `q` | Close |

**Commit message buffer:** write the message, then `Ctrl-c Ctrl-c` (or `:wq`) to commit, or `Ctrl-c Ctrl-k` to cancel.

## Diffview (`<Space>gv…`)

| Key | Action |
|---|---|
| `<Space>gvo` | Open a diff of all uncommitted changes |
| `<Space>gvm` | Diff of the current branch vs the default branch (`origin/HEAD`). Use it to review a branch before a PR |
| `<Space>gvf` | History of the current file (each commit as a diff) |
| `<Space>gvh` | History of the whole repo |
| `<Space>gvc` | Close Diffview |

Run `:DiffviewOpen <rev>` for anything else, e.g. `:DiffviewOpen HEAD~3` or `:DiffviewOpen main..feature`.

**Inside Diffview** (these keys only apply there):

| Key | Action |
|---|---|
| `Tab` / `Shift-Tab` | Next / previous file |
| `]c` / `[c` | Next / previous change in the file (Vim's diff-mode keys; LazyVim leaves them alone in diff windows) |
| `-` | (file panel) Stage / unstage the file |
| `S` / `U` | Stage all / unstage all |
| `X` | Restore the file (discard changes) |
| `<Space>e` / `<Space>b` | Focus / toggle the file panel |
| `g?` | Help |

## Workflows

### Review and commit what you changed
1. `<Space>gg` opens Neogit.
2. `Tab` on files to read the diffs. `s` stages a file or hunk. Select lines in visual mode, then `s`, to stage only part of a hunk.
3. `c` `c`, write the message, `Ctrl-c Ctrl-c`.
4. `P` `p` to push.

Quicker for small changes: `<Space>gs`, `Tab` on each file to stage it, then commit from Neogit, or with `:!git commit -m "…"`.

### Commit only part of a file
In the file: `]h` to the hunk, `<Space>ghp` to preview it, `<Space>ghs` to stage it. Or select lines in visual mode, then `<Space>ghs`.

### "What did I change?" before pushing
`<Space>gD` (hunks vs origin) for a quick look, or `<Space>gvm` for a full side-by-side review of the branch.

### Find who changed a line and why
The inline blame shows the author and summary. `<Space>ghb` gives the full commit message. `<Space>gb` lists every commit that touched the line, with a preview.

### Resolve merge conflicts
1. After a merge or rebase stops with conflicts, run `<Space>gvo`. Conflicted files are listed first.
2. Each conflict opens in a 3-way view (ours | result | theirs).
3. `]x` / `[x` jump between conflicts.
4. Choose a side: `<Space>co` ours, `<Space>ct` theirs, `<Space>cb` base, `<Space>ca` all of them, `dx` delete the conflict region.
5. Save, stage with `-` in the file panel, then continue the merge or rebase from Neogit (`m` or `r` popup → continue).

### Check out a PR
`<Space>gp`, pick the PR, then use the checkout action (press `?` in the picker to see it).
