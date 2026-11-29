export PROFILE="$HOME/.bashrc"
export CLICOLOR=1
export LANG="en_US.UTF-8"

# - Settings ------------------------------------

shopt -s checkwinsize globstar nullglob

# History
HISTSIZE=1000
HISTFILESIZE=2000
HISTCONTROL=ignoreboth
shopt -s histappend

# Arrow navigation
bind '"\e[5C": forward-word'
bind '"\e[5D": backward-word'
bind '"\e[1;5C": forward-word'
bind '"\e[1;5D": backward-word'

# - Aliases -------------------------------------

alias ls='ls --group-directories-first --color=auto'
alias la='ls -A'
alias ll='la -lh'
alias l='ll -CF'
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'
alias mkdir='mkdir -pv'
alias rmdir='rmdir -v'

alias path='printf "%s\n" "$PATH" | tr ":" "\n"'
alias dotfiles='git --git-dir="$HOME/.dotfiles/" --work-tree="$HOME"'
alias dot='dotfiles'
