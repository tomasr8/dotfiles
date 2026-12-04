HISTFILE=~/.zsh_history
HISTSIZE=60000
SAVEHIST=50000

setopt HIST_REDUCE_BLANKS
setopt HIST_EXPIRE_DUPS_FIRST

export PATH=~/.local/bin:$PATH
alias gits="git status"

# Rust-powered Zsh plugins
source ~/.zsh-plugins/plugin.zsh

# Activate the nearest venv: looks for .venv/, venv/ or env/ in the
# current directory, then in each parent in turn.
s() {
    local dir=$PWD activate
    while true; do
        # (N) drops candidates that don't exist, so the loop body only
        # runs for a real activate script.
        for activate in $dir/{.venv,venv,env}/bin/activate(N); do
            source $activate
            return
        done
        [[ $dir == / ]] && break
        dir=$dir:h
    done
    print -u2 "s: no venv in $PWD or any parent"
    return 1
}
