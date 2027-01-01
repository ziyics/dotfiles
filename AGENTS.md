# AGENTS.md

`mise run lint:rules` checks what a script can; pre-commit and CI run it. This file keeps the reasons.

- The checkout lives at `~/github/dotfiles`. Never read, print or commit `~/.config/zsh/local.zsh`; it may hold secrets. `~/.config/mise/config.local.toml` is untracked because it names work npm CLIs.
- Source files carry no comments except tool markers. Decisions go here.
- The only targets are macOS desktop, WSL Ubuntu 22.04 CLI, Fedora Linux desktop and Windows. Platform config auto-loads through mise platform environments: `mise.unix.toml` is the shared Unix CLI base, `mise.macos.toml` is macOS desktop, `mise.linux.toml` is Linux CLI prerequisites and fonts for WSL Ubuntu 22.04 and Fedora desktop, and `mise.windows.toml` is Windows. `.miserc.toml` sets `auto_env = true` and `lint:rules` rejects `env` conditions. CI sets `MISE_AUTO_ENV: "false"` and `MISE_ENV: unix`, and installs Linux container prerequisites directly, so it skips all GUI and font packages.
- Unix CLI formulas live in `mise.unix.toml`; `mise.linux.toml` adds `brew:wl-clipboard` and Linux fonts. Language runtimes and their managers are mise tools: Node, uv and Go in the global config, Rust and the Pi coding agent in `mise.unix.toml`; Claude Code and oxfmt are installed outside the repo under `~/.local`. apt installs WSL Ubuntu 22.04 prerequisites, since Ubuntu 22.04's apt zoxide recurses on `cd`; dnf installs Fedora CLI prerequisites. WSL never touches Windows.
- `mise.linux.toml` holds Linux CLI tools and fonts only. Linux desktop apps such as Ghostty, VS Code and WebKitGTK are not managed by this repo.
- Magpie on Linux uses the official install command without flags from `mise-tasks/install-magpie`, so the installer picks the desktop app when GTK 3 and WebKitGTK 4.1 are present and the terminal build otherwise. macOS uses its GUI cask and Windows uses the `scoop:magpie/magpie-app` package.
- Fonts live in `mise.macos.toml` for macOS and `mise.linux.toml` for Linux, including WSL CLI.
- Zsh is one file, `dot_zshrc`. Aliases and non-secret variables live in mise's `[shell_alias]` and `[env]`; zsh keeps options, key bindings, completion, prompt, plugins and shell functions (sudo toggle, proxy, codex wrapper, skills helper).
- Zsh plugins are plain clones from `[bootstrap.repos]`. zsh-completions joins `fpath` before `compinit`; fzf-tab, autosuggestions, highlighting and history-substring-search load last, in that order, after mise sets their variables.
- `lint:rules` allows only `brew shellenv`, `mise activate zsh`, `zoxide init --cmd cd zsh` and uv completion generation as zsh command substitutions, and rejects the OMZ git plugin because it forks Git at startup. On WSL, `dot_zshenv` strips `/mnt/c` PATH entries and adds the PowerShell, VS Code and Scoop shim paths.
- `vcs_info` owns Git; Git discovery is skipped only where no repository can exist.
- `dot_zshrc` wraps `codex` to add `--no-daemon` for default/TUI invocations and pass known subcommands or an explicit `--no-daemon` through, so herdr hooks get the right pane ID.
- OmniWM needs macOS 26, which mise can't check. An unavailable WinGet ID fails the run.
- A shell `GOPATH` overrides `go env -w`, so Go manages its own paths. mise installs the latest Go and adds `~/go/bin` to PATH.
- Node, uv, Go, shared environment variables and `github.credential_command` live in mise's global config (`dot_config/mise/config.toml`). Work npm CLIs live in `config.local.toml`; Claude Code and oxfmt are installed outside the repo under `~/.local` so they do not depend on mise's npm backend. mise ignores the credential in a project config, and without it tap lookups hit GitHub's rate limit.
- Claude Code needs `--allow-scripts=@anthropic-ai/claude-code` during `npm install -g --prefix ~/.local`, or its postinstall skips the native binary.
- uv manages Python interpreters, packages, virtual environments and tools, so mise only installs uv and leaves Python versions to uv.
- `dot_zshrc` and `dot_zprofile` both source `brew.zsh`; `dot_zshrc` runs `mise activate zsh`, while `dot_zprofile` prepends the mise shims directory directly because `mise activate --shims` would fork to print that one line. `[bootstrap.mise_shell_activate]` is not configured.
- A tap whose repository isn't `homebrew-<name>` needs its URL pinned, as Chest's does.
- Nushell on Windows gets its files without changing the user environment. The msstore ID is Apple Music. mise doesn't manage Scoop buckets, so a hook adds Magpie's.
- Nushell's `source` needs a real file, so the Windows `post-dotfiles` hook writes zoxide's init output to `~/.zoxide.nu` with `--cmd cd`; `config.nu` sources it and aliases `ws` to `wsl --shutdown`. PowerShell profiles are not managed by this repo.
- Nushell's `env.nu` holds inherited variables, where a top-level `$env.X = ...` already reaches child processes; `export-env` is only needed inside modules. `config.nu` assigns `$env.config` fields by dot path so the default menus and keybindings survive. `PATH` is deduped in `env.nu` because Nushell doesn't do it.
- `MISE_BASH_PATH` in `[env]` points mise tasks at Scoop Git's bash. Scoop doesn't put it on PATH, so mise would pick the WSL launcher, which can't run Windows script paths. mise reads `[env]` before resolving the task shell.
- macOS defaults apply only when `mise.macos-defaults.toml` changes, so the hand-tuned Dock survives. Any byte change counts, so reformatting it restarts Dock and Finder.
- Delete a setting that equals the default only if every supported build shares that default. tmux `mouse`, and Vim's `showcmd`, `wildmenu` and `nocompatible`, vary by build, version or system vimrc.
- `brew shellenv` runs even when Homebrew already leads PATH. Vim-Plug is copied once so `:PlugUpgrade` can replace it.
- `login_shell` is `/bin/zsh`, not `zsh`: mise resolves `zsh` to `/usr/bin/zsh`, then runs `chsh`, which asks for a password.
- `~/.zshenv` and `~/.gitconfig` are managed blocks, so lines other tools add stay out of the repo. `template = "tera"` makes an entry a block. `.zshenv` renders the Windows username through `exec()` at bootstrap because WSL exports no Windows username; the PATH filter stays in the shell file because mise `[env]` activates after compinit and cannot drop PATH entries.
- Hooks live in `.git/hooks/` and the global `core.hooksPath` hooks call them. The `bootstrap` task writes them through stdout because `mise generate git-pre-commit --write` would overwrite the global hook.
- Before a PR, run `.github/workflows/install.yml` locally with `arbitre` and Docker if you can; check macOS on GitHub after pushing.
