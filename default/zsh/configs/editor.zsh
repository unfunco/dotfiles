# SPDX-FileCopyrightText: 2026 Daniel Morris <daniel@honestempire.com>
# SPDX-License-Identifier: MIT

export EDITOR=nvim
export GIT_EDITOR=$EDITOR
export VISUAL=$EDITOR

autoload -Uz edit-command-line
zle -N edit-command-line
bindkey '^X^E' edit-command-line
