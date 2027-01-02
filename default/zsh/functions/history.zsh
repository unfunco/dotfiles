# SPDX-FileCopyrightText: 2027 Daniel Morris <daniel@honestempire.com>
# SPDX-License-Identifier: MIT

_archived_commands() {
  local file
  for file in "$HOME"/.history/zsh/*/*/*_*.txt(.NOn); do
    fc -p "$file" $((HISTSIZE + 1)) 0
    # Zsh omits the current event from $history.
    print -s -- ''
    (( $#history )) && printf '%s\0' "${(u)history[@]}"
    fc -P
  done
}

_search_history_archive() {
  local selected
  if selected=$(_archived_commands | fzf --read0 --scheme=history --query="$LBUFFER"); then
    BUFFER=$selected
    CURSOR=${#BUFFER}
  fi
  zle reset-prompt
}

zle -N _search_history_archive
bindkey '^X^R' _search_history_archive
