<div align="center">

# Dotfiles

**A macOS development environment tuned around Nix, Neovim, WezTerm, Herdr, and fast terminal workflows.**

<p>
  <img src="https://img.shields.io/badge/Nix-0f172a?style=for-the-badge&logo=nixos&logoColor=7EBAE4" alt="Nix">
  <img src="https://img.shields.io/badge/Neovim-0f191f?style=for-the-badge&logo=neovim&logoColor=57A143" alt="Neovim">
  <img src="https://img.shields.io/badge/WezTerm-111827?style=for-the-badge&logo=wezterm&logoColor=white" alt="WezTerm">
  <img src="https://img.shields.io/badge/Herdr-1e1b2e?style=for-the-badge" alt="Herdr">
  <img src="https://img.shields.io/badge/Zellij-101820?style=for-the-badge&logo=windowsterminal&logoColor=white" alt="Zellij">
</p>

<img src="./img/nvim.png" alt="Neovim setup screenshot" width="900">

<sub>Terminal background artwork by <a href="https://x.com/avocadoneko">@avocadoneko</a>.</sub>

</div>

## Overview

This repository is the source of truth for my `~/.config`.

It is built for a keyboard-first macOS setup: reproducible packages through Nix, a Lua-based Neovim IDE, a highly customized terminal stack, and small CLI tools wired together for day-to-day engineering work.

## Gopher startup animation

WezTerm plays a short Gopher animation when a tab or pane opens, then displays Fastfetch.

<p align="center"><img src="./img/gopher-startup.gif" alt="Gopher startup animation in WezTerm" width="900"></p>

The animation frames, editable ASCII Motion project, and Fastfetch logo live in
[`fastfetch/gopher/`](./fastfetch/gopher/). To regenerate them from the source
images, run `go -C fastfetch/gopher run . all` (Go 1.27.3, ImageMagick, and
ASCII Motion MCP required). Run `go -C fastfetch/gopher run . export` to export
the frames from an edited project without rebuilding it.

Gopher design by Renée French. Reference wallpaper by
[@avocadoneko](https://x.com/avocadoneko).

## Stack

| Area | Tools |
| --- | --- |
| System | Nix, nix-darwin, Home Manager |
| Editor | Neovim nightly, Lua, LSP, Treesitter, Telescope |
| Terminal | WezTerm, Herdr, Zellij, Starship, Fish |
| UI | Fastfetch |
| CLI | GitHub CLI, lazygit, ghq, ripgrep, fd, fzf, eza, bat, zoxide |
| Files | Yazi, htop, btop |
| Dev | Go, Node.js, Rust, Terraform, Docker-adjacent tooling |

## Highlights

- `flake.nix` defines the macOS/Home Manager entrypoint.
- `nvim/` contains the editor configuration, split into options, keybinds, extensions, LSP, and templates.
- `wezterm/` keeps terminal appearance, keymaps, transparency, and background
  behavior isolated; `bar.wezterm` renders the themed tab and status bars.
- `herdr-app/` configures Herdr, the desktop app for terminals and coding agents:
  layouts, theme, keys, and mods. The `zj-*` mods recreate Zellij's pane, tab,
  move, resize, and session modes; edit `zj-pane/mode.js` and run
  `just herdr-sync` to copy it to the others.
- `zellij/` provides modal terminal multiplexing with explicit pane/tab workflows.
- `yazi/` configures the terminal file manager's keybindings and theme.

## Neovim plugins

<details>
<summary><strong>UI and appearance</strong></summary>

| Plugin | Purpose |
| --- | --- |
| `folke/tokyonight.nvim` | TokyoNight Storm color scheme with transparent editor background. |
| `nvim-lualine/lualine.nvim` | Global status line. |
| `akinsho/bufferline.nvim` | Buffer tabs and diagnostics. |
| `goolord/alpha-nvim` | Start dashboard. |
| `folke/noice.nvim` + `rcarriga/nvim-notify` | Command-line, messages, and notifications UI. |
| `j-hui/fidget.nvim` | Compact LSP progress indicators and notification history. |
| `Bekaboo/dropbar.nvim` | File-path and symbol breadcrumbs in the winbar. |
| `shellRaining/hlchunk.nvim` | Indent guides and scope highlighting. |
| `echasnovski/mini.animate` | Small UI animations. |
| `nvim-tree/nvim-web-devicons` | Filetype icons. |
| `MeanderingProgrammer/render-markdown.nvim` | Rendered Markdown previews in-buffer. |
</details>

<details>
<summary><strong>Navigation and files</strong></summary>

| Plugin | Purpose |
| --- | --- |
| `nvim-telescope/telescope.nvim` | Fuzzy finding for files, text, buffers, and more. |
| `nvim-telescope/telescope-file-browser.nvim` | File-browser picker for Telescope. |
| `nvim-telescope/telescope-project.nvim` | Project picker for Telescope. |
| `tom-anders/telescope-vim-bookmarks.nvim` + `MattesGroeger/vim-bookmarks` | Bookmark search and management. |
| `nvim-tree/nvim-tree.lua` | Sidebar file explorer. |
| `stevearc/oil.nvim` | Edit directories like regular buffers. |
| `folke/flash.nvim` | Fast jump navigation. |
| `kevinhwang91/nvim-hlslens` | Search match count and navigation lens. |
| `dnlhc/glance.nvim` | Definitions, references, and implementations picker. |
| `rmagatti/auto-session` | Saves and restores files, tabs, splits, and terminals per project and Git branch. Session picker: `<leader>ps`. |
</details>

<details>
<summary><strong>Coding and language support</strong></summary>

| Plugin | Purpose |
| --- | --- |
| `neovim/nvim-lspconfig` | Language Server Protocol configuration. |
| `williamboman/mason.nvim` + `williamboman/mason-lspconfig.nvim` | Install and connect language servers. |
| `nvimtools/none-ls.nvim` + `jay-babu/mason-null-ls.nvim` | External formatters and linters through LSP. |
| `nvim-treesitter/nvim-treesitter` + textobjects | Syntax highlighting, structural selection, and text objects. |
| `hrsh7th/nvim-cmp` | Completion menu. |
| `L3MON4D3/LuaSnip` + `rafamadriz/friendly-snippets` | Snippet engine and snippet collection. |
| `onsails/lspkind-nvim` | Icons and labels in completion items. |
| `windwp/nvim-autopairs` | Automatic bracket and quote pairs. |
| `numToStr/Comment.nvim` | Line and block comments. |
| `echasnovski/mini.surround` | Add, delete, and replace surrounding pairs. |
| `mattn/vim-sonictemplate` | Template insertion. |
</details>

<details>
<summary><strong>Git, terminal, and tasks</strong></summary>

| Plugin | Purpose |
| --- | --- |
| `lewis6991/gitsigns.nvim` | Git change signs, hunk staging, and previews. |
| `sindrets/diffview.nvim` | Side-by-side Git diff and file-history views. |
| `stevearc/overseer.nvim` | Project task runner and job manager. |
| `akinsho/toggleterm.nvim` | Toggleable terminal windows. |
| `kazhala/close-buffers.nvim` | Close buffers while preserving window layout. |
| `folke/trouble.nvim` | Diagnostics, quickfix, and location-list UI. |
</details>

## Layout

```text
.
├── flake.nix
├── justfile
├── nix/
│   ├── darwin/
│   └── home/
├── nvim/
├── wezterm/
├── herdr-app/
├── zellij/
├── yazi/
├── fish/
├── btop/
├── fastfetch/
├── claude/
├── scripts/
└── img/
```

## Bootstrap

This repo is intended to live directly at `~/.config`.

1. Install Nix with flakes enabled.
2. Install nix-darwin.
3. Clone this repository to `~/.config`.
4. Apply the host configuration.

```sh
cd ~/.config
just switch
```

Without `just`:

```sh
cd ~/.config
darwin-rebuild switch --impure --flake .#macbook
```

## Commands

```sh
just fmt      # format Nix files
just check    # evaluate flake outputs without building
just dry-run  # show what Nix would build/fetch
just build    # build the darwin system closure
just switch   # apply the darwin configuration
just update   # update flake.lock
just herdr-sync  # copy herdr zj-pane/mode.js to the other zj-* mods
```

## Notes

This is a personal environment, not a generic starter kit. Secrets, machine-local state, caches, and app-generated databases are intentionally excluded from git.

The goal is simple: keep the actual working config under version control, without copying files back and forth.
