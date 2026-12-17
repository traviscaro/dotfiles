#!/usr/bin/env bash
# Symlink dotfiles into $HOME with GNU Stow, choosing packages for this OS.
# Safe to re-run. Any real file that's in the way is moved to <file>.bak.<timestamp>.
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

case "$(uname -s)" in
  Darwin)
    groups=(common macos)
    packages=(git zsh bash tmux alacritty nvim)
    ;;
  Linux)
    if command -v omarchy >/dev/null 2>&1; then
      groups=(common omarchy)
      packages=(git hypr shell bin workspace-sets cliamp xcompose)
    else
      groups=(common)
      packages=(git)
    fi
    ;;
  *)
    echo "Unsupported OS: $(uname -s). On Windows, run windows/copy-config.ps1." >&2
    exit 1
    ;;
esac

if ! command -v stow >/dev/null 2>&1; then
  echo "GNU Stow is not installed. Run this OS's install script first." >&2
  exit 1
fi

timestamp=$(date +%s)

for group in "${groups[@]}"; do
  for pkg in "${packages[@]}"; do
    dir="$DOTFILES/$group/$pkg"
    [[ -d $dir ]] || continue

    # Move aside real files (not symlinks) that would block stow.
    while IFS= read -r -d '' file; do
      target="$HOME/${file#"$dir"/}"
      if [[ -e $target && ! -L $target ]]; then
        mv "$target" "$target.bak.$timestamp"
        echo "Backed up $target -> $target.bak.$timestamp"
      fi
    done < <(find "$dir" -type f -print0)

    # --no-folding links individual files, so apps that add files to their
    # config folders (Omarchy, LazyVim) don't write them into this repo.
    stow --no-folding --restow -d "$DOTFILES/$group" -t "$HOME" "$pkg"
    echo "Linked $group/$pkg"
  done
done
