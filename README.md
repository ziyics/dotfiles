![Dotfiles terminal preview](./dotfiles-preview.png)

# ziyics's dotfiles

## Contents

Managed with [mise](https://mise.jdx.dev/).

- [Zsh](./dot_zshrc) with plain plugin clones, fzf, zoxide and a custom prompt on MacOS and Linux
- [Vim](./dot_vimrc) with Vim-Plug, [tmux](./dot_tmux.conf), [Ghostty](./dot_config/ghostty/config) and [herdr](./dot_config/herdr/config.toml)
- [Node, uv, Go](./dot_config/mise/config.toml) and [Rust](./mise.unix.toml) through mise, plus shared environment variables
- [MacOS preferences](./mise.macos-defaults.toml) for the keyboard, trackpad, Dock, Finder and power
- [Unix CLI tools](./mise.unix.toml) (`dnf` on Fedora, Homebrew on macOS), [MacOS desktop apps and fonts](./mise.macos.toml) and [Fedora CLI tools and fonts](./mise.linux.toml)
- [WinGet and Scoop](./mise.windows.toml) for Windows apps, CLI tools and fonts

## Setup

```sh
git clone https://github.com/ziyics/dotfiles.git
cd dotfiles && mise bootstrap
```
