-------------------
---- AUTOSTART ----
-------------------

-- See https://wiki.hypr.land/Configuring/Basics/Autostart/

-- Autostart necessary processes (like notifications daemons, status bars, etc.)
-- Or execute your favorite apps at launch like this:

hl.on("hyprland.start", function()
	hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
	hl.exec_cmd(os.getenv("HOME") .. "/.local/bin/hypr")
	hl.exec_cmd("waybar & swaync")
	hl.exec_cmd("hypridle & hyprsunset & hyprpaper & hyprctl setcursor Bibata-Original-Ice 20")
	hl.exec_cmd("udiskie -f 'ghostty -e yazi' --smart-tray")

	hl.exec_cmd("ulauncher --hide-window --no-window-shadow")

	hl.exec_cmd("keyd-application-mapper -d")
	hl.exec_cmd("systemctl --user start hyprpolkitagent")
	hl.exec_cmd(os.getenv("HOME") .. "/.local/bin/current-song.sh")
end)
