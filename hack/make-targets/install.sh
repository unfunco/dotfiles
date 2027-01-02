#!/usr/bin/env bash
set -euo pipefail
IFS=$'\n\t'

# shellcheck source=hack/lib/init.sh
source "$(dirname "${BASH_SOURCE[0]}")/../lib/init.sh"

if ! command -v brew >/dev/null; then
  dotfiles::log::error "Homebrew is not installed, see https://brew.sh."
  exit 1
fi

# One package failing to install shouldn't prevent everything else from being
# set up, later steps check for the tools that they need.
dotfiles::log::info "Installing packages..."
packages_installed=true
brew bundle install --file="$DOTFILES/Brewfile" || packages_installed=false

"$DOTFILES/hack/make-targets/link.sh"
"$DOTFILES/hack/make-targets/github.sh"
"$DOTFILES/hack/make-targets/ai.sh"
"$DOTFILES/hack/make-targets/history.sh"

if [[ "$packages_installed" == false ]]; then
  dotfiles::log::error "Some packages failed to install, see the output above."
  exit 1
fi

dotfiles::log::info "Done, open a new terminal to start using everything."
