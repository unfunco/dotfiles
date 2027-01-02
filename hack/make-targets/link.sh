#!/usr/bin/env bash
set -euo pipefail
IFS=$'\n\t'

# shellcheck source=hack/lib/init.sh
source "$(dirname "${BASH_SOURCE[0]}")/../lib/init.sh"

machine="${MACHINE:-$(hostname -s)}"

if ! command -v rcup >/dev/null; then
  dotfiles::log::error "rcm is not installed, run make install first."
  exit 1
fi

if [[ ! -d "$DOTFILES/default/host-$machine" ]]; then
  dotfiles::log::warning "No machine-specific configuration for $machine."
fi

dotfiles::log::info "Linking dotfiles..."

# Older installs linked ~/.ssh to a directory that no longer exists.
if [[ -L "$HOME/.ssh" && ! -e "$HOME/.ssh" ]]; then
  rm "$HOME/.ssh"
fi

if [[ ! -d "$HOME/.ssh" ]]; then
  mkdir -m 700 "$HOME/.ssh"
fi

if [[ ! -d "$HOME/.gnupg" ]]; then
  mkdir -m 700 "$HOME/.gnupg"
fi

# Ignore any ~/.rcrc so that the result depends only on this repository. The zsh
# directory is linked as a whole so that new files are picked up automatically.
RCRC=/dev/null rcup -v -B "$machine" -d "$DOTFILES/default" -S zsh
