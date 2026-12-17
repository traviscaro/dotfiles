#!/usr/bin/env bash
# Layer my apps on top of a fresh Omarchy install, then link dotfiles.
# Omarchy's defaults (nvim/LazyVim, tmux, bash, starship, terminals) are
# kept as-is; only the few overrides in this folder are linked over them.
#
# Usage: ~/Projects/dotfiles/omarchy/install.sh   (run from a terminal; it may ask for sudo)
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

# Plain packages from the Arch/Omarchy repos (skipped if already installed)
omarchy pkg add \
  stow \
  github-cli \
  bitwarden \
  signal-desktop \
  spotify \
  mpv \
  moonlight-qt

# AUR packages
omarchy pkg aur add proton-authenticator-bin

# Blue Yeti mic (046d:0ab7): recovers capture when it stalls. Only if plugged in.
if grep -qsi 046d /sys/bus/usb/devices/*/idVendor && grep -qsi 0ab7 /sys/bus/usb/devices/*/idProduct; then
  omarchy pkg aur add blue-yeti-autoreset
  sudo systemctl enable --now blue-yeti-autoreset.service
  sudo systemctl enable blue-yeti-autoreset-resume.service
fi

# Omarchy's curated installers (they set up drivers, defaults and integration)
omarchy install browser firefox
omarchy install browser chromium
omarchy default browser firefox
omarchy install ai claude
omarchy install ai cli claude
omarchy install dictation superwhisper --background
omarchy install gaming steam
omarchy install gaming tools
omarchy install gaming retroarch
omarchy install gaming xbox-controllers
# omarchy install gaming geforce-now   # launches the app when done; run by hand

# Web apps (skipped if the launcher already exists; an empty icon is fetched from the site)
webapp() {
  [[ -e "$HOME/.local/share/applications/$1.desktop" ]] && return
  omarchy-webapp-install "$1" "$2" "${3:-}" || echo "Skipped web app $1; add it with: omarchy webapp install" >&2
}
webapp "Gmail" "https://mail.google.com"
webapp "Google Calendar" "https://calendar.google.com"
webapp "TickTick" "https://ticktick.com"
webapp "Messenger" "https://www.messenger.com"
webapp "Xbox Cloud Gaming" "https://www.xbox.com/en-US/play" "https://cdn.jsdelivr.net/gh/homarr-labs/dashboard-icons/png/xbox.png"

# Extra themes. Installing one also applies it, so the one I use goes last.
# Already installed themes are left alone.
while read -r name url; do
  [[ -d "$HOME/.config/omarchy/themes/$name" ]] && continue
  omarchy theme install "$url" </dev/null || echo "Skipped theme $name ($url)" >&2
done <<'THEMES'
aetheria         https://github.com/JJDizz1L/aetheria
christmas        https://github.com/b0d3ll/omarchy-christmas-theme
citrus-cynapse   https://github.com/Grey-007/citrus-cynapse
frost            https://github.com/bjarneo/omarchy-frost-theme
living-ink       https://github.com/leaflessbranch/omarchy-living-ink-theme
neon-dusk        https://github.com/daniel-felipe/omarchy-neon-dusk-theme
night-city       https://github.com/spacerodent/night-city
november         https://github.com/JB3AZ/omarchy-november-theme
the-matrix       https://github.com/CerealThriller/omarchy-the-matrix-theme
theme-halloween  https://github.com/PuroDelphi/omarchy-theme-halloween-theme
omarchmas        https://github.com/tonydeagle/omarchy-omarchmas-theme
THEMES

# Turns on Hyprland's blur behind the bar, which shell.json alone doesn't do.
# Runs before linking because it writes to shell.json.
omarchy bar background glassy || true

"$DOTFILES/link.sh"

# Pick up the linked ~/.XCompose
omarchy restart xcompose 2>/dev/null || true

cat <<'EOF'

Done. Remaining manual steps:
  gh auth login           # GitHub auth for git over HTTPS
  Clone the notebook repo to ~/Projects/notebook   # used by today-note (Super+Shift+W)
  Monitors: set scale and layout from the top bar's monitor panel (kept per machine)
  Bitwarden: Settings > enable "Close to tray" (the autostart script relies on it)
EOF
