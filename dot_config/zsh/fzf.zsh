if [[ -o interactive && -t 1 ]] && (( $+commands[fzf] )); then
    source "${commands[fzf]:A:h:h}/shell/key-bindings.zsh"
    source "${commands[fzf]:A:h:h}/shell/completion.zsh"
fi

export FZF_DEFAULT_COMMAND="fd --type f --strip-cwd-prefix --hidden --follow --exclude={.git,.idea,.vscode,node_modules,.cache,.conan}"
export FZF_ALT_C_COMMAND="fd --type d --hidden --exclude .git . $HOME"
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_COMPLETION_TRIGGER='\'
export FZF_DEFAULT_OPTS='--height 80% --info=inline --layout=reverse'

_fzf_compgen_path() {
    fd --hidden --follow --exclude ".git" . "$1"
}

_fzf_compgen_dir() {
    fd --type d --hidden --follow --exclude ".git" . "$1"
}
