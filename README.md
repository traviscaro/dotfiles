# Dotfiles

Minimal by design: lean on each OS's good defaults and layer a few preferences on top.

```
common/    shared on every OS        git
macos/     Mac-only                  zsh (oh-my-zsh + p10k), tmux, alacritty, nvim (LazyVim), bash
omarchy/   Omarchy-only overrides    hypr (bindings, autostart, window rules), shell (bar/dock),
                                     workspace-sets, bin, cliamp, xcompose
windows/   winget apps + git config
link.sh    stows the right packages for the current OS
```

Each folder inside `common/`, `macos/` and `omarchy/` is a [GNU Stow](https://www.gnu.org/software/stow/) package mirroring `$HOME`. `link.sh` links files individually (`--no-folding`) and moves any real file in the way to `<file>.bak.<timestamp>`, so it is safe to re-run.

## New Mac

```sh
curl -fsSL https://raw.githubusercontent.com/traviscaro/dotfiles/main/macos/bootstrap.sh | bash
git clone git@github.com:traviscaro/dotfiles.git ~/.dotfiles
~/.dotfiles/macos/install.sh     # brew packages/apps, oh-my-zsh, p10k, tpm, then link.sh
```

## New Omarchy machine

Install Omarchy, then:

```sh
git clone https://github.com/traviscaro/dotfiles.git ~/Projects/dotfiles
~/Projects/dotfiles/omarchy/install.sh   # apps, web apps, themes, then link.sh
```

Omarchy already ships LazyVim, tmux, bash + starship, and a great git config, so none of those are overridden. Only what I've changed from stock lives in `omarchy/`. To keep a new tweak, move the file into the matching package and re-run `link.sh`.

Workspace sets open a group of apps in a fixed layout: `Super+D` daily, `Super+Shift+D` work, `Super+Alt+D` to pick any. Each one is a file in `omarchy/workspace-sets/`; `daily.toml` explains the settings. They rely on Hyprland, so they don't carry over to macOS or Windows.

Not tracked, because it differs per machine: `~/.config/hypr/monitors.lua`.

`omarchy update` and Omarchy migrations can occasionally rewrite a config file and replace the symlink; re-running `link.sh` restores it (the rewritten copy is kept as a `.bak`).

## New Windows machine

```powershell
# in PowerShell
irm https://raw.githubusercontent.com/traviscaro/dotfiles/main/windows/bootstrap.ps1 | iex
~\.dotfiles\windows\install-apps.ps1
~\.dotfiles\windows\copy-config.ps1
```

Windows is not a dev environment here; it just gets apps and the shared git config.
