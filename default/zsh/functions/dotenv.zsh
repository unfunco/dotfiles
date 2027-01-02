# SPDX-FileCopyrightText: 2026 Daniel Morris <daniel@honestempire.com>
# SPDX-License-Identifier: MIT

dotenv() {
  if [[ ! -f .env ]]; then
    >&2 echo "Could not find a .env file."
    return 1
  fi

  setopt localoptions extendedglob
  local _dotenv_line
  while IFS= read -r _dotenv_line || [[ -n $_dotenv_line ]]; do
    _dotenv_line=${_dotenv_line%$'\r'}
    _dotenv_line=${_dotenv_line##[[:blank:]]#}
    [[ -z $_dotenv_line || $_dotenv_line == \#* ]] && continue
    if [[ $_dotenv_line != [A-Za-z_][A-Za-z0-9_]#=* ]]; then
      >&2 echo "Expected KEY=value in .env."
      return 1
    fi
    export "$_dotenv_line" || return 1
  done < .env
}
