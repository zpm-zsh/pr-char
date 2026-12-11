#!/usr/bin/env zsh

0="${${ZERO:-${0:#$ZSH_ARGZERO}}:-${(%):-%N}}"
0="${${(M)0:#/*}:-$PWD/$0}"

if (( $+functions[zpm] )); then
  zpm load zpm-zsh/colors
fi

: ${PR_CHAR_SYMBOL:='❯'}
: ${PR_CHAR_ROOT_SYMBOL:='#'}

typeset -g pr_char=''

_pr_char() {
  local RETVAL=$?

  if [[ "$EUID" == 0 ]]; then
    pr_char=" %{${c[red]}${c[bold]}%}${PR_CHAR_ROOT_SYMBOL//\%/%%}%{${c[reset]}%}"
  elif [[ $RETVAL == 0 ]]; then
    pr_char=" %{${c[green]}${c[bold]}%}${PR_CHAR_SYMBOL//\%/%%}%{${c[reset]}%}"
  else
    pr_char=" %{${c[red]}${c[bold]}%}${PR_CHAR_SYMBOL//\%/%%}%{${c[reset]}%}"
  fi
}

autoload -Uz add-zsh-hook
add-zsh-hook precmd _pr_char
_pr_char
