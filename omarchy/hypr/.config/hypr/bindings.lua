-- Keep only your personal keybinding overrides here. Add new bindings with
-- o.bind or replace defaults with o.rebind.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding. o.rebind takes the same arguments as o.bind.
-- This example replaces the default file manager with Flea.
-- o.rebind("SUPER + SHIFT + F", "File manager", { launch = "flea" })

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, { panel = "omarchy.emojis" })

-- Replace SUPER+SHIFT+/ (was: 1Password) with Bitwarden.
o.rebind("SUPER + SHIFT + " .. require("default.hypr.keyboard").key("SLASH"), "Passwords", { launch = "bitwarden-desktop", focus = "^Bitwarden$" })

-- Replace SUPER+SHIFT+W (was: Omawrite with an empty document) with today's note in ~/Projects/notebook.
o.rebind("SUPER + SHIFT + W", "Notes", os.getenv("HOME") .. "/.local/bin/today-note")

-- Daily set: Gmail, Calendar, TickTick and notes on workspace 2.
-- Apps and layout are in ~/.config/workspace-sets/daily.toml.
o.bind("SUPER + D", "Daily workspace", os.getenv("HOME") .. "/.local/bin/workspace-set daily")

-- Work set: Claude, Firefox, Claude Code and a terminal on workspace 3.
-- Apps and layout are in ~/.config/workspace-sets/work.toml.
o.bind("SUPER + SHIFT + D", "Work workspace", os.getenv("HOME") .. "/.local/bin/workspace-set work")

-- Pick a workspace set from a pop-up. Lists every file in ~/.config/workspace-sets.
o.bind("SUPER + ALT + D", "Workspace sets", os.getenv("HOME") .. "/.local/bin/workspace-set --menu")
