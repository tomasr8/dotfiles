HISTFILE=~/.zsh_history
HISTSIZE=60000
SAVEHIST=50000

setopt HIST_REDUCE_BLANKS
setopt HIST_EXPIRE_DUPS_FIRST

export PATH=~/.local/bin:$PATH
alias gits="git status"

# Rust-powered Zsh plugins
source ~/.zsh-plugins/plugin.zsh

# nvm
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
# nvm end

# pnpm
export PNPM_HOME='/home/tomas/.local/share/pnpm'
case ":$PATH:" in
  ":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end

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
