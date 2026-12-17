#!/usr/bin/env bash
# Install Homebrew packages/apps, shell tooling, then link dotfiles.
set -uo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Packages
packages=(
  docker
  doppler
  fd
  gh
  lazygit
  neovim
  nvm
  pnpm
  redis
  ripgrep
  stow
  supabase
  tmux
  z
)

# Apps
apps=(
  adobe-acrobat-reader
  alacritty
  # android-studio
  # anylist
  bitwarden
  # boom-3d
  cleanshot
  clickup
  datagrip
  # discord
  # figma
  # firefox
  # font-hack-nerd-font
  font-meslo-for-powerlevel10k # "MesloLGS NF", used by alacritty.toml + p10k
  # gather
  # google-chrome
  # google-drive
  # grammarly
  # iterm2
  keyboardcleantool
  maccy
  messenger
  # microsoft-teams
  # mongodb-compass
  mullvad-browser
  ngrok
  # nordvpn
  # parallels
  rectangle
  # rider
  rocket
  sf-symbols
  slack
  spotify
  streamlabs-obs
  visual-studio-code
  vlc
  zoom
)
# TODO: notion
# TODO: ticktick
# TODO: vanilla
# TODO: jetbrains toolbox
# TODO: postman
# TODO: arc browser
# TODO: docker
# TODO: da vinci resolve?
# TODO: affinity design tools
# TODO: canva
# TODO: colorslurp

brew install "${packages[@]}"
brew install --cask "${apps[@]}"

# oh-my-zsh (keep our .zshrc) + powerlevel10k theme
if [[ ! -d $HOME/.oh-my-zsh ]]; then
  RUNZSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi
p10k="$HOME/.oh-my-zsh/custom/themes/powerlevel10k"
[[ -d $p10k ]] || git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$p10k"

# Alacritty color themes (alacritty.toml imports solarized_dark from here)
themes="$HOME/.config/alacritty/themes"
[[ -d $themes ]] || git clone --depth=1 https://github.com/alacritty/alacritty-theme "$themes"

# tmux plugin manager
[[ -d $HOME/.tmux/plugins/tpm ]] || git clone https://github.com/tmux-plugins/tpm "$HOME/.tmux/plugins/tpm"

# TODO: Setup node env with nvm

"$DOTFILES/link.sh"

echo
echo "Done. Next: gh auth login, open a new terminal, and run nvim once to let LazyVim install plugins."
