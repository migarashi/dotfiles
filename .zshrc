autoload -Uz compinit && compinit -i

alias cp='cp -i'
alias grep='grep --color=auto'
alias l='ls -G'
alias la='ls -Ga'
alias ll='ls -Gl'
alias mv='mv -i'

eval "$(starship init zsh)"
