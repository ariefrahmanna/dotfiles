# Exit if not running interactively
[[ $- != *i* ]] && return

# --- History ---
HISTCONTROL=ignoreboth
HISTSIZE=1000
HISTFILESIZE=2000
shopt -s histappend

# --- Shell Options ---
shopt -s checkwinsize
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"

# --- Prompt ---
git_prompt() {
    local branch flags ahead behind
    branch=$(git symbolic-ref --short HEAD 2>/dev/null || git rev-parse --short HEAD 2>/dev/null) || return
    flags=""

    git diff --quiet --ignore-submodules 2>/dev/null || flags+="*"
    git diff --cached --quiet --ignore-submodules 2>/dev/null || flags+="+"
    [ -n "$(git ls-files --others --exclude-standard 2>/dev/null)" ] && flags+="?"

    if read -r behind ahead < <(git rev-list --left-right --count '@{u}...HEAD' 2>/dev/null); then
        [ "${ahead:-0}" -gt 0 ] && flags+="↑${ahead}"
        [ "${behind:-0}" -gt 0 ] && flags+="↓${behind}"
    fi

    printf ' (%s%s)' "$branch" "$flags"
}

PS1='\[\033[1;92m\]\u\[\033[0m\]@\[\033[1;94m\]\h \[\033[1;93m\]\w\[\033[1;96m\]$(git_prompt)\[\033[0m\]\n\[\033[1;97m\]\$ \[\033[0m\]'

# --- Colors & Aliases ---
if [ -x /usr/bin/dircolors ]; then
    eval "$(dircolors -b ~/.dircolors 2>/dev/null || dircolors -b)"
    alias ls='ls --color=auto'
    alias grep='grep --color=auto'
fi

alias ll='ls -alF'
alias la='ls -A'
alias l='ls -CF'

# --- Aliases ---
if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

# --- Bash Completion ---
if ! shopt -oq posix; then
    if [ -f /usr/share/bash-completion/bash_completion ]; then
        . /usr/share/bash-completion/bash_completion
    elif [ -f /etc/bash_completion ]; then
        . /etc/bash_completion
    fi
fi
