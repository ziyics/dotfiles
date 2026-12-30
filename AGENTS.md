# AGENTS.md

`mise run lint:rules` enforces the mechanical rules below; the pre-commit hook and CI run it. Lines here keep the reasons a script can't state.

- Keep the checkout at `~/github/dotfiles`. Never read, print or commit `~/.config/zsh/local.zsh`; it may hold secrets, so it stays outside mise's dotfile lifecycle. `~/.config/mise/config.local.toml` is also untracked; it lists work npm CLIs whose names stay out of this public repo.
- Source comments are for tool markers only. Record non-obvious decisions here.
- Unix CLI tools come from Homebrew only; apt fills prerequisites, since Ubuntu 22.04's apt zoxide recurses on `cd`. Set up each OS natively; WSL never touches Windows.
- Keep completion and ZLE prerequisites synchronous; load highlighting and fzf-tab last. Zinit clones plugins on the first start, so checks discard it. Zinit writes `._zinit` and `.zwc` into its plugin directories, so they stay out of `[bootstrap.repos]`.
- Zsh startup avoids subprocesses; `lint:rules` allowlists the few `eval`s that must stay. `mise activate --shims` only prints one PATH line, so `.zprofile` writes it directly. On WSL, zsh scans every PATH entry, so keep only needed Windows paths; Scoop needs PowerShell.
- Skip Git discovery only when no repository is possible. Keep `vcs_info` in charge of branches and Git operations.
- Codex runs with `--no-daemon` so herdr hooks get the right pane ID.
- OmniWM needs macOS 26, which mise can't check; it is limited to Apple silicon and may fail on older macOS. Unavailable WinGet IDs fail the run too.
- A shell `GOPATH` overrides `go env -w`, so Go paths stay with Go.
- Node and npm CLIs come from mise's global config. `github.credential_command` lives there because mise ignores it in a project config; without it, tap lookups hit GitHub's anonymous rate limit.
- `[bootstrap.mise_shell_activate]` skips files that `[dotfiles]` symlinks, so the activation lines are written into `dot_zshrc` and `dot_zprofile` by hand.
- Windows Nushell gets its files without changing the user environment. The msstore IDs are Apple Music and Raycast. mise doesn't manage Scoop bucket URLs, so a hook adds Magpie's.
- A third-party tap needs its URL pinned when its repository isn't `homebrew-<name>`; Chest's official tap is `boringbar/chest`.
- macOS defaults apply only when `mise.macos-defaults.toml` changes, through `on_change` on a state copy. Applying them every run would undo the hand-tuned Dock.
- Request `brew shellenv` even if its bin and sbin already lead PATH.
- Copy Vim-Plug once so `:PlugUpgrade` can replace it.
- `login_shell` is `/bin/zsh` because mise resolves `zsh` to `/usr/bin/zsh` and runs `chsh` when `/etc/passwd` says `/bin/zsh`, and `chsh` prompts for a PAM password.
- `~/.zshenv` and `~/.gitconfig` are managed blocks so lines other tools add, such as `core.hooksPath`, stay out of the repo. `template = "tera"` is what makes mise treat those entries as block edits.
- The global `core.hooksPath` hooks call `.git/hooks/`, where `pre-commit` runs `mise run lint` and `commit-msg` runs `mise run lint:commit`. `mise generate git-pre-commit --write` writes into `core.hooksPath` and would replace the global hook, so a fresh clone prints each hook and redirects it: `mise generate git-pre-commit --hook commit-msg --task lint:commit > .git/hooks/commit-msg`, and the same with `--task lint` for `pre-commit`; then `chmod +x` both.
- Before opening a PR, run `.github/workflows/install.yml` locally with `arbitre` and Docker when possible. Verify macOS on GitHub after pushing.
