![Dotfiles terminal preview](./dotfiles-preview.png)

# ziyics's dotfiles

## Contents

Managed with [mise](https://mise.jdx.dev/).

- [Zsh](./dot_zshrc) with plain plugin clones, fzf, zoxide and a [custom prompt](./dot_config/zsh/prompt.zsh) on macOS and Linux
- [Vim](./dot_vimrc) with Vim-Plug, [tmux](./dot_tmux.conf), [Ghostty](./dot_config/ghostty/config) and [herdr](./dot_config/herdr/config.toml)
- [Node, uv, Go](./dot_config/mise/config.toml) and [Rust](./mise.unix.toml) through mise, plus shared environment variables
- [macOS preferences](./mise.macos-defaults.toml) for the keyboard, trackpad, Dock, Finder and power
- [Homebrew](./mise.unix.toml) for Unix CLI tools, macOS apps and fonts; [Apt](./mise.unix.toml) for Linux prerequisites
- [WinGet and Scoop](./mise.windows.toml) for Windows apps, CLI tools and fonts

## Setup

```sh
git clone https://github.com/ziyics/dotfiles.git
cd dotfiles && mise bootstrap
```
