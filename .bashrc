# ~/.bashrc

case $- in
    *i*) ;;
      *) return;;
esac

HISTCONTROL=ignoreboth
shopt -s histappend
shopt -s checkwinsize
HISTSIZE=1000
HISTFILESIZE=2000

alias launch='gtk-launch "$(ls ~/.local/share/applications/ | fzf)"'

eval "$(~/.local/bin/mise activate bash)"

export EDITOR="${EDITOR:-kak}"
export VISUAL="${VISUAL:-$EDITOR}"
export GPG_TTY="$(tty)"
export PATH="$HOME/.local/bin:$PATH"
