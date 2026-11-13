alias -- gnuls=/bin/ls
alias -- l='eza -l'
alias -- la='eza -la'
alias -- ls=eza
alias -- rg-git-pull-rebase-all='ls | xargs -I % sh -xc '\''cd % && git diff-index --quiet HEAD -- && git pull --rebase'\'''
alias -- ssh='TERM=xterm-256color ssh'
alias -- tmux='tmux -f $XDG_CONFIG_HOME/tmux/tmux.conf'
alias -- vi=nvim
alias -- vim=nvim
alias -- vimdiff='nvim -d'