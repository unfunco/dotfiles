#!/usr/bin/env bash
set -euo pipefail
IFS=$'\n\t'

# shellcheck source=hack/lib/init.sh
source "$(dirname "${BASH_SOURCE[0]}")/../lib/init.sh"

ai="$HOME/Code/ai"

dotfiles::log::info "Setting up AI skills..."
if [[ -d "$ai/.git" ]]; then
  git -C "$ai" pull --ff-only ||
    dotfiles::log::warning "Could not update $ai, continuing with it as it is."
else
  git clone git@github.com:unfunco/ai.git "$ai"
fi

"$ai/install.sh"
