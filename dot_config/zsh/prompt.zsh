autoload -Uz vcs_info
zmodload zsh/datetime

zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:git:*' formats '[%b]'
zstyle ':vcs_info:git:*' actionformats '[%b|%a]'
zstyle -e ':vcs_info:git:*' command '
    reply=(git)
    if [[ -z ${GIT_DIR-} ]]; then
        local dir=${${:-.}:A}
        while [[ $dir == /* ]]; do
            [[ -e ${dir%/}/.git || -e ${dir%/}/HEAD || -L ${dir%/}/HEAD ]] && break
            if [[ $dir == / ]]; then reply=(/dev/null); break; fi
            dir=${dir:h}
        done
    fi
'

typeset -F cmd_start_time=0
typeset -g _prompt_dir='' _prompt_elapsed=''

preexec() { cmd_start_time=$EPOCHREALTIME }

precmd() {
    vcs_info
    _collapsed_pwd
    _format_cmd_time
    cmd_start_time=0
}

_format_cmd_time() {
    _prompt_elapsed=''
    (( cmd_start_time > 0 )) || return 0
    local -F elapsed=$(( EPOCHREALTIME - cmd_start_time ))
    (( elapsed >= 1 )) || return 0
    local -i whole=$(( elapsed )) hours minutes
    (( hours = whole / 3600, minutes = whole % 3600 / 60 ))
    local seconds=$(( elapsed - hours * 3600 - minutes * 60 ))
    if (( hours )); then
        printf -v _prompt_elapsed '%dh %dm %.1fs' $hours $minutes $seconds
    elif (( minutes )); then
        printf -v _prompt_elapsed '%dm %.1fs' $minutes $seconds
    else
        printf -v _prompt_elapsed '%.1fs' $seconds
    fi
}

_collapsed_pwd() {
    local directory="$PWD" part
    local -i i
    if [[ "$directory" == "$HOME" ]]; then
        _prompt_dir='~'
        return 0
    fi
    [[ "$directory" == "$HOME/"* ]] && directory="~${directory#"$HOME"}"
    local -a parts=("${(s:/:)directory}")
    for (( i = 1; i < $#parts; i++ )); do
        part=$parts[i]
        if (( $#part > 1 )); then
            [[ "$part" = .* ]] && part=${part//./}
            parts[i]=$part[1]
        fi
    done
    directory=${(j:/:)parts}
    _prompt_dir=${directory//\%/%%}
}

setopt PROMPT_SUBST
export PROMPT='%(0#.%F{red}root@%F{white}%m:.)%F{cyan}%B$_prompt_dir%b%F{green}${vcs_info_msg_0_}%(!.%F{red}%B#%b%f.%F{white}>%f) '
export RPROMPT='%F{red}%(?..%?)%f $_prompt_elapsed'
