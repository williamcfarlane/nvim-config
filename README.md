# nvim-config

My Neovim config, using [lazy.nvim](https://github.com/folke/lazy.nvim) for plugins.

**Plugins:** Telescope, Treesitter, Neo-tree, LSP via Mason (Lua, C/C++, C#, Java), blink.cmp completion, which-key, gitsigns, autopairs, Tokyo Night + lualine.

## Install

```sh
brew install neovim ripgrep fd tree-sitter-cli openjdk@21 jdtls
git clone git@github.com:williamcfarlane/nvim-config.git ~/.config/nvim
nvim
```

lazy.nvim installs the plugins and Mason installs the Lua and C# language servers on first launch.

Notes:
- **C/C++** uses Apple's `clangd` from the Xcode Command Line Tools (`xcode-select --install`).
- **C#** needs the [.NET SDK](https://dotnet.microsoft.com/download).
- **Java**: `jdtls` comes from Homebrew because Mason's download is broken, and it runs on Homebrew's latest `openjdk`. Projects use Java 21 via `JAVA_HOME` in `~/.zshrc`.

## Layout

```
init.lua              loads the three files below
lua/config/options.lua    editor settings
lua/config/keybinds.lua   leader key and general keymaps
lua/config/lazy.lua       lazy.nvim bootstrap
lua/plugins/*.lua         one file per plugin
```

## Cheat sheet

My keymap cheat sheet is kept outside this repo at `~/Documents/nvim-cheatsheet.html`. Open it in a browser and edit the HTML directly to add shortcuts.
