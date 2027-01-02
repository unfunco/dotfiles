#!/usr/bin/env bash
set -euo pipefail
IFS=$'\n\t'

# shellcheck source=hack/lib/init.sh
source "$(dirname "${BASH_SOURCE[0]}")/../lib/init.sh"

machine="${MACHINE:-$(hostname -s)}"
email="$(git config --global --includes user.email)"
name="$(git config --global --includes user.name)"
ssh_key="$HOME/.ssh/id_ecdsa"
scopes="admin:public_key,write:gpg_key"

github_accepts_ssh_key() {
  # GitHub doesn't provide shell access, so this fails even when it works.
  local output
  output="$(ssh -o BatchMode=yes -T git@github.com 2>&1 || true)"
  [[ "$output" == *"successfully authenticated"* ]]
}

# Uploading keys needs more access than gh asks for by default.
request_key_scopes() {
  local granted
  granted="$(gh api --include user | grep -i '^x-oauth-scopes:' || true)"
  if [[ "$granted" != *admin:public_key* ||
    ! "$granted" =~ (write|admin):gpg_key ]]; then
    gh auth refresh --hostname github.com --scopes "$scopes"
  fi
}

signing_key_id() {
  # Listing fails when there isn't a matching key.
  { gpg --batch --list-secret-keys --with-colons "$1" 2>/dev/null || true; } |
    awk -F: '$1 == "sec" { id = $5 } END { print id }'
}

if ! gh api user --silent 2>/dev/null; then
  dotfiles::log::info "Signing in to GitHub..."
  gh auth login --hostname github.com --git-protocol ssh --web \
    --skip-ssh-key --scopes "$scopes"
fi

# Trust the host keys published by the API, unattended jobs can't answer the
# prompt to accept them.
known_hosts="$HOME/.ssh/known_hosts"
if ! ssh-keygen -F github.com -f "$known_hosts" >/dev/null 2>&1; then
  gh api meta --jq '.ssh_keys[] | "github.com " + .' >>"$known_hosts"
fi

if [[ ! -f "$ssh_key" ]]; then
  dotfiles::log::info "Creating an SSH key..."
  ssh-keygen -t ecdsa -b 384 -C "$email" -f "$ssh_key"
fi

# Keep the passphrase in the keychain so that unattended jobs can use the key.
if ! github_accepts_ssh_key; then
  ssh-add --apple-use-keychain "$ssh_key"
fi

if ! github_accepts_ssh_key; then
  dotfiles::log::info "Adding the SSH key to GitHub..."
  request_key_scopes
  gh ssh-key add "$ssh_key.pub" --title "$machine"
  if ! github_accepts_ssh_key; then
    dotfiles::log::error "GitHub does not accept $ssh_key."
    exit 1
  fi
fi

signing_key="$(git config --global --includes user.signingkey || true)"
if [[ -z "$signing_key" || -z "$(signing_key_id "$signing_key")" ]]; then
  signing_key="$(signing_key_id "<$email>")"

  if [[ -z "$signing_key" ]]; then
    dotfiles::log::info "Creating a GPG key, save its passphrase in the keychain when asked..."
    gpg --quick-generate-key "$name <$email>" nistp384 sign 2y
    signing_key="$(signing_key_id "<$email>")"
  fi

  request_key_scopes
  if [[ "$(gh gpg-key list)" != *"$signing_key"* ]]; then
    gpg --armor --export "$signing_key" | gh gpg-key add --title "$machine" -
  fi

  machine_config="$DOTFILES/default/host-$machine/gitconfig-machine"
  mkdir -p "$(dirname "$machine_config")"
  git config --file "$machine_config" user.signingkey "$signing_key"
  "$DOTFILES/hack/make-targets/link.sh"
  dotfiles::log::warning "Commit $machine_config to keep this machine's signing key."
fi
