#!/usr/bin/env bash
set -euo pipefail
IFS=$'\n\t'

# shellcheck source=hack/lib/init.sh
source "$(dirname "${BASH_SOURCE[0]}")/../lib/init.sh"

if ! command -v brew >/dev/null; then
  dotfiles::log::error "Homebrew is not installed, see https://brew.sh."
  exit 1
fi

dotfiles::log::info "Installing packages..."
brew bundle install --file="$DOTFILES/Brewfile"

"$DOTFILES/hack/make-targets/link.sh"
