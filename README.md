# Daniel does dotfiles

## Getting started

### Requirements

* [macOS] 11+

### Installation

Install [Homebrew] for package management.

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
echo 'eval "$(/opt/homebrew/bin/brew shellenv zsh)"' >> "$HOME/.zprofile"
eval "$(/opt/homebrew/bin/brew shellenv zsh)"
```

Clone the repository and install everything.

```bash
git clone https://github.com/unfunco/dotfiles.git
cd dotfiles
make install
```

This installs the packages in the `Brewfile`, then uses [rcm] to symbolically
link the files in `default` to your home directory, prefixed with a period so
that they're hidden. This allows dotfiles to be edited in place and committed.
Use `make link` to update the links without installing packages.

### Machines

Files in `default/host-<hostname>` are only linked on the machine with that
hostname, which is useful for things like Git signing keys. The hostname can be
overridden with `MACHINE`.

```bash
make install MACHINE=mona
```

## License

Copyright © 2016 [Daniel Morris](https://unfun.co)  
Made available under the terms of the [MIT License](LICENSE.md).

[homebrew]: https://brew.sh/
[macos]: https://www.apple.com/uk/macos/
[rcm]: https://github.com/thoughtbot/rcm
