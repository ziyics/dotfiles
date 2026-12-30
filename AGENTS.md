# AGENTS.md

`mise run lint:rules` checks what a script can; pre-commit and CI run it. This file keeps the reasons.

- The checkout lives at `~/github/dotfiles`. Never read, print or commit `~/.config/zsh/local.zsh`; it may hold secrets. `~/.config/mise/config.local.toml` is untracked because it names work npm CLIs.
- Source files carry no comments except tool markers. Decisions go here.
- Unix CLI tools come from Homebrew; apt installs only prerequisites, since Ubuntu 22.04's apt zoxide recurses on `cd`. WSL never touches Windows.
- Zsh load order matters: completion and ZLE prerequisites load first and synchronously; highlighting and fzf-tab load last. Zinit writes into its plugin directories, so they stay out of `[bootstrap.repos]`, and checks discard the first start, when it clones them.
- Zsh startup forks nothing. The OMZ git plugin forks Git, so it stays out. On WSL, zsh scans every PATH entry, so PATH keeps only the Windows paths in use; Scoop shims need PowerShell.
- `vcs_info` owns Git; Git discovery is skipped only where no repository can exist.
- Codex runs with `--no-daemon` so herdr hooks get the right pane ID.
- OmniWM needs macOS 26, which mise can't check. An unavailable WinGet ID fails the run.
- A shell `GOPATH` overrides `go env -w`, so Go manages its own paths.
- Node, npm CLIs and `github.credential_command` live in mise's global config. mise ignores the credential in a project config, and without it tap lookups hit GitHub's rate limit.
- `[bootstrap.mise_shell_activate]` skips symlinked dotfiles, so `dot_zshrc` and `dot_zprofile` activate mise themselves. `.zprofile` sets the shims PATH directly; `mise activate --shims` would fork to print that one line.
- A tap whose repository isn't `homebrew-<name>` needs its URL pinned, as Chest's does.
- Nushell on Windows gets its files without changing the user environment. The msstore IDs are Apple Music and Raycast. mise doesn't manage Scoop buckets, so a hook adds Magpie's.
- macOS defaults apply only when `mise.macos-defaults.toml` changes, so the hand-tuned Dock survives. Any byte change counts, so reformatting it restarts Dock and Finder.
- Delete a setting that equals the default only if every supported build shares that default. tmux `mouse`, and Vim's `showcmd`, `wildmenu` and `nocompatible`, vary by build, version or system vimrc.
- `brew shellenv` runs even when Homebrew already leads PATH. Vim-Plug is copied once so `:PlugUpgrade` can replace it.
- `login_shell` is `/bin/zsh`, not `zsh`: mise resolves `zsh` to `/usr/bin/zsh`, then runs `chsh`, which asks for a password.
- `~/.zshenv` and `~/.gitconfig` are managed blocks, so lines other tools add stay out of the repo. `template = "tera"` makes an entry a block.
- Hooks live in `.git/hooks/` and the global `core.hooksPath` hooks call them. `mise generate git-pre-commit --write` would overwrite the global hook, so on a fresh clone redirect its output and `chmod +x`: `--hook pre-commit --task lint` and `--hook commit-msg --task lint:commit`.
- Before a PR, run `.github/workflows/install.yml` locally with `arbitre` and Docker if you can; check macOS on GitHub after pushing.
