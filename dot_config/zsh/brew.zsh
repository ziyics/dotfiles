[[ -n ${HOMEBREW_PREFIX:-} ]] || for brew_prefix in /opt/homebrew /home/linuxbrew/.linuxbrew; do
    [[ -x $brew_prefix/bin/brew ]] && eval "$(PATH="$brew_prefix/bin:$PATH" "$brew_prefix/bin/brew" shellenv "${ZSH_VERSION:+zsh}${BASH_VERSION:+bash}")" && break
done
unset brew_prefix
[[ -n ${HOMEBREW_PREFIX:-} ]]
