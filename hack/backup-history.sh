#!/usr/bin/env bash

set -euo pipefail

# cron starts with a minimal PATH. Git signing and Codex imports use Homebrew tools.
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"

exec "$HOME/.history/sync" "$@"
