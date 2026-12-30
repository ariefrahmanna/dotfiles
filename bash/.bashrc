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
    command -v git >/dev/null 2>&1 || return

    local branch flags="" ahead behind
    local c_reset=$'\033[0m'
    local c_branch=$'\033[1;96m'
    local c_dirty=$'\033[1;91m'     # Bright red for unstaged changes (*)
    local c_staged=$'\033[1;92m'    # Bright green for staged changes (+)
    local c_untracked=$'\033[1;93m' # Bright yellow for untracked files (?)
    local c_ahead=$'\033[1;95m'     # Bright magenta for commits ahead of upstream
    local c_behind=$'\033[1;94m'    # Bright blue for commits behind upstream

    # Get current branch name, or fall back to short commit hash in detached HEAD; exit if not a repo.
    branch=$(git symbolic-ref --short HEAD 2>/dev/null || git rev-parse --short HEAD 2>/dev/null) || return

    # Working tree and index status flags.
    git diff --quiet --ignore-submodules 2>/dev/null || flags+="${c_dirty}*${c_branch}"
    git diff --cached --quiet --ignore-submodules 2>/dev/null || flags+="${c_staged}+${c_branch}"
    [ -n "$(git ls-files --others --exclude-standard 2>/dev/null)" ] && flags+="${c_untracked}?${c_branch}"

    # Upstream divergence (ahead / behind @{u}).
    if read -r behind ahead < <(git rev-list --left-right --count '@{u}...HEAD' 2>/dev/null); then
        [ "${ahead:-0}" -gt 0 ] && flags+="${c_ahead}↑${ahead}${c_branch}"
        [ "${behind:-0}" -gt 0 ] && flags+="${c_behind}↓${behind}${c_branch}"
    fi

    printf ' %s(%s%s%s)%s' "$c_branch" "$branch" "$flags" "$c_branch" "$c_reset"
}

PS1="\[\033[1;92m\]\u\[\033[0m\]@\[\033[1;94m\]\h \[\033[1;93m\]\w\$(git_prompt)\n\[\033[1;97m\]\$ \[\033[0m\]"

# --- Colors & Aliases ---
if [ -x /usr/bin/dircolors ]; then
    eval "$(dircolors -b ~/.dircolors 2>/dev/null || dircolors -b)"
    alias ls='ls --color=auto'
    alias grep='grep --color=auto'
fi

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
