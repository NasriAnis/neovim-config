# My Neovim configuration

Built on LazyVim.

## Install

Needs Neovim 0.12+, `git`, `ripgrep`, `fd`, a C compiler and a [Nerd Font](https://www.nerdfonts.com). Made on Linux with Neovim 0.13.

```bash
mv ~/.config/nvim ~/.config/nvim.bak   # only if you already have a config
git clone https://github.com/NasriAnis/neovim-config.git ~/.config/nvim
nvim
```

The first start downloads all the plugins; restart Neovim when it is done.

## My plugins

They are separate repos, installed automatically:

- [termdeck.nvim](https://github.com/NasriAnis/termdeck.nvim): several full-screen terminals that show what is running, done or failed, and when an AI agent needs you
- [themepick.nvim](https://github.com/NasriAnis/themepick.nvim): small theme list with live preview
- [recompile.nvim](https://github.com/NasriAnis/recompile.nvim): run a build command per project, and run it again with one key

## Usage

How to use it (keys, git, search, languages): see [docs/README.md](docs/README.md).
