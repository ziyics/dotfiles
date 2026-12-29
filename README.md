![Dotfiles terminal preview](./dotfiles-preview.png)

# ziyics's dotfiles

## Contents

Managed with [mise](https://mise.jdx.dev/).

- [Vim](./dot_vimrc) with Vim-Plug
- [Zsh](./dot_zshrc) with Zinit, fzf, and zoxide on macOS and Linux
- [tmux](./dot_tmux.conf), and [herdr](./dot_config/herdr/config.toml)
- [macOS preferences](./mise.macos-defaults.toml) for the keyboard, trackpad, Dock, Finder, and power
- [Homebrew](./mise.unix.toml) for Unix CLI tools, macOS apps and fonts
- [Apt](./mise.unix.toml) for Linux prerequisites; [WinGet and Scoop](./mise.windows.toml) for Windows packages

## Setup

Install [mise](https://mise.jdx.dev/installing-mise.html) and make sure Git is on `PATH`.

```sh
mise bootstrap --from https://github.com/ziyics/dotfiles.git --from-dir "$HOME/github/dotfiles"
```
