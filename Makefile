SHELL := /usr/bin/env bash

.SHELLFLAGS := -o errexit -o pipefail -o nounset -c

MAKEFLAGS += --no-builtin-rules
MAKEFLAGS += --warn-undefined-variables
MAKEFLAGS += --silent

.EXPORT_ALL_VARIABLES:
.SUFFIXES:

define INSTALL_INFO
# Set up everything, packages, dotfiles, GitHub, AI skills and history.
endef
.PHONY: install
ifeq ($(HELP),y)
install:
	echo "$$INSTALL_INFO"
else
install:
	hack/make-targets/install.sh
endif

define LINK_INFO
# Link dotfiles into the home directory.
endef
.PHONY: link
ifeq ($(HELP),y)
link:
	echo "$$LINK_INFO"
else
link:
	hack/make-targets/link.sh
endif

define GITHUB_INFO
# Sign in to GitHub and set up SSH and signing keys.
endef
.PHONY: github
ifeq ($(HELP),y)
github:
	echo "$$GITHUB_INFO"
else
github:
	hack/make-targets/github.sh
endif

define AI_INFO
# Clone unfunco/ai to ~/Code/ai and install the skills.
endef
.PHONY: ai
ifeq ($(HELP),y)
ai:
	echo "$$AI_INFO"
else
ai:
	hack/make-targets/ai.sh
endif

define HISTORY_INFO
# Clone unfunco/history to ~/.history and sync it daily.
endef
.PHONY: history
ifeq ($(HELP),y)
history:
	echo "$$HISTORY_INFO"
else
history:
	hack/make-targets/history.sh
endif
