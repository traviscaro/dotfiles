#!/usr/bin/env bash
# Step 1 on a new Mac: Xcode CLI tools + Homebrew, then clone this repo.

xcode-select --install

/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
eval "$(/opt/homebrew/bin/brew shellenv)"

cat <<'MSG'
Bootstrapped. Add an SSH key to GitHub (or use `brew install gh && gh auth login`), then:

  git clone git@github.com:traviscaro/dotfiles.git ~/.dotfiles
  ~/.dotfiles/macos/install.sh
MSG
