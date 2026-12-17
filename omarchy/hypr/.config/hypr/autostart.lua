-- Extra autostart processes.
-- o.launch_on_start("my-service")

-- Bitwarden, hidden in the tray
o.launch_on_start(os.getenv("HOME") .. "/.local/bin/bitwarden-tray-start")

-- Daily set: Gmail, Calendar, TickTick and Claude Duet on workspace 2
o.launch_on_start(os.getenv("HOME") .. "/.local/bin/workspace-set daily")
