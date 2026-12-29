# AGENTS.md

- Keep the checkout at `~/github/dotfiles`. Never read, print or commit `~/.config/zsh/local.zsh`; it may hold secrets, so it stays outside mise's dotfile lifecycle.
- Keep source comments for tool markers only. Record non-obvious decisions here.
- Unix CLI tools come from Homebrew only; apt fills prerequisites, since Ubuntu 22.04's apt zoxide recurses on `cd`. Set up each OS natively; WSL never touches Windows.
- Keep completion and ZLE prerequisites synchronous; load highlighting and fzf-tab last. Zinit clones plugins on the first start, so checks discard it.
- Avoid startup subprocesses. The OMZ git plugin forks Git, so it stays out. On WSL, zsh scans every PATH entry, so keep only needed Windows paths; Scoop needs PowerShell.
- Skip Git discovery only when no repository is possible. Keep `vcs_info` in charge of branches and Git operations.
- Run the Codex TUI with `--no-daemon` so herdr hooks get the right pane ID.
- OmniWM needs macOS 26, which mise can't check; it is limited to Apple silicon and may fail on older macOS. Unavailable WinGet IDs fail the run too.
- Leave Go paths to Go. A shell `GOPATH` overrides `go env -w`.
- Node stays on NVM. Installers must not edit Zsh startup files.
- Windows Nushell gets its files without changing the user environment. The msstore IDs are Apple Music and Raycast. mise doesn't manage Scoop bucket URLs, so a hook adds Magpie's.
- Request `brew shellenv` even if its bin and sbin already lead PATH.
- Copy Vim-Plug once so `:PlugUpgrade` can replace it.
- Write `login_shell` as `/bin/zsh`, not `zsh`: mise resolves `zsh` to `/usr/bin/zsh` and runs `chsh` when `/etc/passwd` says `/bin/zsh`, and `chsh` prompts for a PAM password. Keep `~/.zshenv` a regular file with a managed block, not a symlink to `dot_zshenv`.
- Before opening a PR, run `.github/workflows/install.yml` locally with `arbitre` and Docker when possible. Verify macOS on GitHub after pushing.
- Pass `--contrib CC1,CT1` to gitlint; it replaces the list in `.gitlint`.
