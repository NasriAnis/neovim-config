# Languages

Each language comes from a **LazyVim extra** (enabled in `lazyvim.json`, managed with `:LazyExtras`).
An extra sets up the language server, the treesitter parser, the formatter and, when available, the debugger. Mason installs the tools automatically the first time.

All the general keys from [code-lsp.md](code-lsp.md) (`gd`, `gr`, `<Space>ca`, `<Space>cr`, …) work in every language. Below are only the extras.

## Rust (`lang.rust` + `lua/plugins/rustaceanvim.lua`)

Uses **rustaceanvim** (rust-analyzer with extra features). Clippy runs on every save, so lints show up as diagnostics.

| Key | Action |
|---|---|
| `K` | Hover **with actions** (run, debug, go to impl…). Press `K` again to enter the float |
| `<Space>ca` | Rust code actions (grouped like in VS Code) |
| `<Space>cR` | **Runnables**: pick a binary, test or example to run |
| `<Space>dr` | Debuggables (needs the debugger, see below) |
| `<Space>cE` | Expand the macro under the cursor |
| `<Space>cp` | Go to the parent module |

Useful commands: `:RustLsp testables`, `:RustLsp explainError`, `:RustLsp renderDiagnostic` (the full cargo-style error), `:RustLsp openCargo`, `:RustLsp openDocs` (docs.rs for the symbol).

**Cargo.toml** (crates.nvim): crate names and versions complete as you type, `K` on a crate shows its info and versions, and `<Space>ca` offers "upgrade crate" and similar actions. Outdated versions are shown inline.

## Python (`lang.python`)

LSP: **pyright** (types, go-to) + **ruff** (lint and format).

| Key | Action |
|---|---|
| `<Space>cv` | **Select a virtualenv** (finds `.venv`, poetry, conda, …). The choice is remembered per project |
| `<Space>dPt` / `<Space>dPc` | Debug the test method / class (needs `dap.core`) |

Tip: if imports show as unresolved, the wrong venv is active. Use `<Space>cv`.

## C / C++ (`lang.clangd`)

LSP: **clangd** with clang-tidy, background indexing and detailed completion.

| Key | Action |
|---|---|
| `<Space>ch` | Switch between source and header |
| `gD` | Go to declaration |

clangd needs a `compile_commands.json` in the project root (or `build/`) to understand include paths and flags:

- CMake: `cmake -B build -DCMAKE_EXPORT_COMPILE_COMMANDS=ON`, then symlink it: `ln -s build/compile_commands.json .`
- Make: `bear -- make`
- ESP-IDF: `idf.py build` generates `build/compile_commands.json`. clangd also has to be allowed to run the Xtensa compiler. Uncomment the `--query-driver` example in `lua/plugins/lsp-config.lua`.

Project-specific flags go in a `.clangd` file in the project root.

## JSON / TOML / Git files

- **JSON** (`lang.json`): schema validation and completion for `package.json`, `tsconfig.json`, GitHub workflows and more (SchemaStore).
- **TOML** (`lang.toml`): taplo for completion, validation and formatting.
- **Git** (`lang.git`): highlighting for commit messages, rebase todo lists, `.gitignore`, `.gitattributes`.

## Markdown

**markview.nvim** renders Markdown in the buffer: headings, tables, checkboxes, code blocks. The raw text comes back on the line you're editing.

| Command | Action |
|---|---|
| `:Markview toggle` | Turn rendering on/off for this buffer |
| `:Markview splitToggle` | Raw text on one side, rendered preview on the other |

## Compiling (like Emacs' `M-x compile`)

Works from any file in the project. The command runs in the project root and its output opens below. Your files are saved first.

| Key | Action |
|---|---|
| `<Space>mm` | Type a command to run. The project's last one is filled in (at first `make` or `cargo build`) |
| `<Space>mr` | Run the last command again without asking |
| `<Space>mk` | Stop it |
| `<Space>mo` | Open the output (also while it's still running) |
| `Enter` in the output | Jump to the file and line of that error |
| `]q` / `[q` | Next / previous error, from any window |

The first error is already selected, so use `Enter` (or `:cc`) for it; `]q` goes to the second. Errors written as `file:line:col` are clickable for any command. For programs that keep running, like `make qemu`, use the terminal (`Ctrl-/`).

## Other tools

- **vim-dispatch**: `:Make` runs `makeprg` in the background and puts errors in the quickfix list (`<Space>xQ`). `:Dispatch <cmd>` runs any command the same way, e.g. `:Dispatch cargo test`. `:Start <cmd>` runs it in a new terminal window.

## Adding another language

1. `:LazyExtras`, find `lang.<name>` (go, typescript, docker, yaml, zig, …), press `x` on it, restart.
2. Or install just a server with `:Mason` and enable it in `lua/plugins/lsp-config.lua` under `servers = { name = {} }`.
3. Debugging for any language: enable `dap.core` in `:LazyExtras`. Then `<Space>db` toggles a breakpoint, `<Space>dc` starts/continues, `<Space>du` toggles the debug UI.
