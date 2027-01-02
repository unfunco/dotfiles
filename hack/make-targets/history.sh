#!/usr/bin/env bash
set -euo pipefail
IFS=$'\n\t'

# shellcheck source=hack/lib/init.sh
source "$(dirname "${BASH_SOURCE[0]}")/../lib/init.sh"

history="$HOME/.history"

dotfiles::log::info "Setting up history..."
if [[ -d "$history/.git" ]]; then
  git -C "$history" pull --rebase --autostash ||
    dotfiles::log::warning "Could not update $history, continuing with it as it is."
else
  # Shells opened after linking have already started writing here, so clone
  # elsewhere and check out around the existing files.
  temporary_directory="$(mktemp -d)"
  trap 'rm -rf "$temporary_directory"' EXIT
  git clone --no-checkout git@github.com:unfunco/history.git \
    "$temporary_directory/history"
  mkdir -p "$history"
  mv "$temporary_directory/history/.git" "$history/.git"
  git -C "$history" reset --quiet
  git -C "$history" checkout-index --all --quiet
fi

"$history/install.sh"
