# AGENTS.md

`mise run lint:rules` checks what a script can; pre-commit and CI run it. This file keeps the reasons.

- The checkout lives at `~/github/dotfiles`. Never read, print or commit `~/.config/zsh/local.zsh`; it may hold secrets. `~/.config/mise/config.local.toml` is untracked because it names work npm CLIs.
- Source files carry no comments except tool markers. Decisions go here.
- The only targets are macOS desktop, WSL Ubuntu 22.04 CLI, Fedora Linux desktop and Windows. Platform config auto-loads through mise platform environments: `mise.unix.toml` is the shared Unix CLI base, `mise.macos.toml` is macOS desktop, `mise.linux.toml` is Fedora desktop, `mise.wsl.toml` adds WSL Ubuntu 22.04 apt prerequisites and skips Linux desktop entries and fonts, and `mise.windows.toml` is Windows. `.miserc.toml` sets `auto_env = true` and `lint:rules` rejects `env` conditions. CI sets `MISE_AUTO_ENV: "false"`; Ubuntu tests `unix,wsl` and macOS tests `unix`, so neither installs desktop packages.
- Unix CLI tools come from Homebrew, except language runtimes and their managers, which mise owns, Claude Code and oxfmt, which npm installs into `~/.local`, and the Pi coding agent, which mise's npm backend installs. apt installs only WSL Ubuntu 22.04 prerequisites, since Ubuntu 22.04's apt zoxide recurses on `cd`; dnf installs Fedora CLI and desktop packages. WSL never touches Windows.
- Fonts and desktop apps live only in `mise.macos.toml` and `mise.linux.toml`; `mise.wsl.toml` skips them on WSL.
- Fedora desktop extras live in `mise.linux.toml`: dnf entries add Ghostty from its Fedora COPR and the WebKitGTK library Magpie needs. Magpie has a macOS cask, but no Linux package manager, so the Linux desktop post-packages hook runs `mise-tasks/install-magpie` only outside WSL; the task skips when already installed.
- Zsh is one file, `dot_zshrc`. Aliases and non-secret variables live in mise's `[shell_alias]` and `[env]`; zsh keeps only what must run in the shell: options, widgets, completion, prompt and functions that change shell state.
- Zsh plugins are plain clones from `[bootstrap.repos]`. zsh-completions joins `fpath` before `compinit`; fzf-tab, autosuggestions, highlighting and history-substring-search load last, in that order, after mise sets their variables.
- Zsh startup forks nothing. The OMZ git plugin forks Git, so it stays out. On WSL, zsh scans every PATH entry, so PATH keeps only the Windows paths in use; Scoop shims need PowerShell.
- `vcs_info` owns Git; Git discovery is skipped only where no repository can exist.
- Codex runs with `--no-daemon` so herdr hooks get the right pane ID.
- OmniWM needs macOS 26, which mise can't check. An unavailable WinGet ID fails the run.
- A shell `GOPATH` overrides `go env -w`, so Go manages its own paths. mise installs the latest Go and adds `~/go/bin` to PATH.
- Node, uv, Go, shared environment variables and `github.credential_command` live in mise's global config. Work npm CLIs live in `config.local.toml`; Claude Code and oxfmt are installed locally under `~/.local` so they do not depend on mise's npm backend. mise ignores the credential in a project config, and without it tap lookups hit GitHub's rate limit.
- Claude Code needs `--allow-scripts=@anthropic-ai/claude-code` during `npm install -g --prefix ~/.local`, or its postinstall skips the native binary.
- uv manages Python interpreters, packages, virtual environments and tools, so mise only installs uv and leaves Python versions to uv.
- `[bootstrap.mise_shell_activate]` skips symlinked dotfiles, so `dot_zshrc` and `dot_zprofile` activate mise themselves. `.zprofile` sets the shims PATH directly; `mise activate --shims` would fork to print that one line.
- A tap whose repository isn't `homebrew-<name>` needs its URL pinned, as Chest's does.
- Nushell on Windows gets its files without changing the user environment. The msstore ID is Apple Music. mise doesn't manage Scoop buckets, so a hook adds Magpie's.
- Nushell's `source` needs a real file, so zoxide's init output lives in `~/.zoxide.nu` and the `post-dotfiles` hook regenerates it with `--cmd cd`. `cd` jumps only when zoxide's hook is loaded, and zoxide records nothing until then. The same `--cmd cd` and a `ws` alias for `wsl --shutdown` sit in the PowerShell profiles, which this repo doesn't manage because mise bootstrap adds its `mise activate pwsh` line to them directly.
- Nushell's `env.nu` holds inherited variables, where a top-level `$env.X = ...` already reaches child processes; `export-env` is only needed inside modules. `config.nu` assigns `$env.config` fields by dot path so the default menus and keybindings survive. `PATH` is deduped in `env.nu` because Nushell doesn't do it.
- `MISE_BASH_PATH` in `[env]` points mise tasks at Scoop Git's bash. Scoop doesn't put it on PATH, so mise would pick the WSL launcher, which can't run Windows script paths. mise reads `[env]` before resolving the task shell.
- macOS defaults apply only when `mise.macos-defaults.toml` changes, so the hand-tuned Dock survives. Any byte change counts, so reformatting it restarts Dock and Finder.
- Delete a setting that equals the default only if every supported build shares that default. tmux `mouse`, and Vim's `showcmd`, `wildmenu` and `nocompatible`, vary by build, version or system vimrc.
- `brew shellenv` runs even when Homebrew already leads PATH. Vim-Plug is copied once so `:PlugUpgrade` can replace it.
- `login_shell` is `/bin/zsh`, not `zsh`: mise resolves `zsh` to `/usr/bin/zsh`, then runs `chsh`, which asks for a password.
- `~/.zshenv` and `~/.gitconfig` are managed blocks, so lines other tools add stay out of the repo. `template = "tera"` makes an entry a block. `.zshenv` renders the Windows username through `exec()` at bootstrap because WSL exports no Windows username; the PATH filter stays in the shell file because mise `[env]` activates after compinit and cannot drop PATH entries.
- Hooks live in `.git/hooks/` and the global `core.hooksPath` hooks call them. The `bootstrap` task writes them through stdout because `mise generate git-pre-commit --write` would overwrite the global hook.
- Before a PR, run `.github/workflows/install.yml` locally with `arbitre` and Docker if you can; check macOS on GitHub after pushing.
