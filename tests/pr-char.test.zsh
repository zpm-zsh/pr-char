#!/usr/bin/env zsh
source "${PROMPT_BUILDER:?set PROMPT_BUILDER to a zpm-zsh/prompt-builder checkout}/ci/harness.zsh"

load_plugin colors
load_plugin pr-char

# The root branch needs EUID 0, which cannot be faked: run it inside a user
# namespace that maps the current user to root.
if (( EUID == 0 )); then
  assert_eq ' #' "$(plain "$pr_char")" 'default root symbol'
  run_hooks 1
  assert_eq ' #' "$(plain "$pr_char")" 'root symbol is shown after an error too'
  PR_CHAR_ROOT_SYMBOL='R'
  run_hooks 0
  assert_eq ' R' "$(plain "$pr_char")" 'PR_CHAR_ROOT_SYMBOL set after load'
  harness_finish
fi

assert_eq ' ❯' "$(plain "$pr_char")" 'default symbol on success'
assert_match $'\e\\[[0-9;]*32m' "$(print -r -- "${pr_char//(%\{|%\})/}" | { read -r l; print -r -- "${(%)l}" })" 'success is green'

run_hooks 1
assert_eq ' ❯' "$(plain "$pr_char")" 'default symbol on error'
assert_match $'\e\\[[0-9;]*31m' "$(print -r -- "${pr_char//(%\{|%\})/}" | { read -r l; print -r -- "${(%)l}" })" 'error is red'

PR_CHAR_SYMBOL='>'
run_hooks 0
assert_eq ' >' "$(plain "$pr_char")" 'PR_CHAR_SYMBOL set after load'

PR_CHAR_SYMBOL='%'
run_hooks 1
assert_match '%' "$(plain "$pr_char")" 'a literal % in the symbol is shown'
assert_eq 0 "$(plain "$pr_char" | grep -c '%{')" 'a literal % does not open a prompt escape'

if (( $+commands[unshare] )) && unshare -Ur true 2>/dev/null; then
  unshare -Ur zsh "${(%):-%N}"
  assert_eq 0 $? 'root branch (user namespace)'
else
  print -r -- "SKIP: cannot become root in a user namespace"
fi

harness_finish
