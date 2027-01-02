#!/usr/bin/env bash
set -euo pipefail

# Sets up a new Mac, or updates one that is already set up:
#
#   curl -fsSL https://dotfiles.unfun.co/install.sh | bash
#
# This runs before the repository has been cloned, so it can't use hack/lib.

DOTFILES="$HOME/Code/dotfiles"

main() {
  if [[ "$(uname -sm)" != "Darwin arm64" ]]; then
    echo "These dotfiles only support Macs with Apple silicon." >&2
    exit 1
  fi

  if [[ ! -x /opt/homebrew/bin/brew ]]; then
    # This also installs the Xcode command line tools, including Git.
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  fi
  eval "$(/opt/homebrew/bin/brew shellenv bash)"

  if [[ -d "$DOTFILES/.git" ]]; then
    git -C "$DOTFILES" pull --ff-only ||
      echo "Could not update $DOTFILES, continuing with it as it is." >&2
  else
    git clone https://github.com/unfunco/dotfiles.git "$DOTFILES"
  fi

  make -C "$DOTFILES" install
}

# When piped into bash, stdin is this script, so prompts need the terminal. The
# exit is on the same line so that bash has read everything it needs by then.
if { : </dev/tty; } 2>/dev/null; then
  main </dev/tty; exit
else
  main; exit
fi
