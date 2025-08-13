#export BROWSER="firefox"
#export EDITOR="nvim"
#export VISUAL="nvim"
#export TERMINAL="alacritty"

alias startai="sudo systemctl start ollama"
alias stopai="sudo systemctl stop ollama"

HISTFILE=~/.config/zsh/.zsh_hist
HISTSIZE=10000
SAVEHIST=10000
setopt appendhistory

autoload -Uz compinit
setopt PROMPT_SUBST
compinit
zstyle ':completion:*' menu select
source $HOME/.config/zsh/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh
source $HOME/.config/zsh/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

#PROMPT=%B%F{093}" 󰣇"%B%F{000}" ["%B%F{015}%~%B%F{000}"]"%B%F{093}" "%b%F{015}
PROMPT=%B%F{015}" 󰣇"%B%F{000}" ["%B%F{015}%~%B%F{000}"]"%B%F{015}" "%b%F{015}
RPROMPT=%B%F{015}%*

TIMEFMT=$'\n================\n CPU\t%P\n user\t%*U\n system\t%*S\n total\t%*E\n================'

export PATH=$PATH:/home/main/.spicetify

export PATH=$PATH:/home/main/.millennium/ext/bin
