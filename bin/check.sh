#!/bin/bash
set -euo pipefail
cd -P "${1:-$(dirname "$0")/..}"
fail() { echo "FAIL: $*" >&2; exit 1; }

export PATH="$HOME/.local/bin:$PATH" TERM="${TERM:-xterm-256color}"
. dot_config/zsh/brew.zsh || fail 'Homebrew environment unavailable'
for file in .nvm/alias/default .config/zsh/local.zsh .local/share/zinit/zinit.git/zinit.zsh .vim/autoload/plug.vim; do
  [[ -f "$HOME/$file" ]] || fail "Missing ~/$file"
done
[[ -s "$HOME/.nvm/nvm.sh" ]] || fail 'nvm not installed'
[[ ! -L "$HOME/.config/zsh/local.zsh" ]] || fail 'local.zsh should be a regular file'

mise bootstrap status --missing
if [[ "$OSTYPE" == darwin* ]]; then
  mise -E macos-defaults bootstrap macos defaults status --missing
fi

out=$(mise bootstrap --yes 2>&1) || fail "$out"
out=$(mise bootstrap --dry-run 2>&1) || fail "$out"
[[ "$out" != *install.sh* ]] || fail "$out"

shell=$(command -v zsh)
check_zsh() {
  env -u HOMEBREW_PREFIX PATH="$HOME/.local/bin:/usr/bin:/bin" "$shell" -ic '
    for cmd in brew zsh curl fzf fd go rg zoxide tmux tldr uv uvx rustup; do
      command -v "$cmd" >/dev/null || { print -ru2 -- "$cmd not installed"; exit 1; }
    done
    [[ $_comps[uv] == _complete_uv && $_comps[uvx] == _complete_uv ]] || { print -ru2 -- "uv completions not registered"; exit 1; }
    [[ $_comps[zinit] == _zinit ]] || { print -ru2 -- "zinit completion not registered"; exit 1; }
    [[ ${commands[node]} == "$HOME/.nvm/versions/node/"*/bin/node ]] && node --version >/dev/null || { print -ru2 -- "NVM default Node is unavailable"; exit 1; }
    rustc --version >/dev/null || exit 1
    fzf --zsh >/dev/null
  '
}
check_clean() { err=$(check_zsh </dev/null 2>&1 >/dev/null) && [[ -z "$err" ]]; }
check_clean || check_clean || fail "zsh startup or PATH check failed: $err"
echo "OK"
