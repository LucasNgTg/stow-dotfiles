---------------------
---- KEYBINDINGS ----
---------------------

local p = require("modules.programs")

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more
hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(p.terminal))
local closeWindowBind = hl.bind(mainMod .. " + C", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)
hl.bind(
	mainMod .. " + CONTROL + SHIFT + M",
	hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'")
)
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(p.fileManager))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd(p.menu))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
-- hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit")) -- dwindle only

hl.bind(mainMod .. " + I", hl.dsp.window.swap({ target = "next" }))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(p.browser))
hl.bind(mainMod .. " + BACKSPACE", hl.dsp.exec_cmd("wleave -x --protocol layer-shell"))
hl.bind(mainMod .. " + EQUAL", hl.dsp.exec_cmd("swaync-client -t -sw"))
hl.bind(mainMod .. " + INSERT", hl.dsp.exec_cmd("hyprctl switchxkblayout all next"))

hl.bind("PRINT", hl.dsp.exec_cmd("XDG_CURRENT_DESKTOP=sway flameshot gui"))
hl.bind("SHIFT + PRINT", hl.dsp.exec_cmd("hyprshot -m window -o ~/Pictures/screenshot"))
hl.bind(mainMod .. " + ESCAPE", hl.dsp.exec_cmd("hyprlock --grace 3"))

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))

hl.bind(mainMod .. " + LEFT", hl.dsp.window.move({ x = -10, y = 0, relative = true }))
hl.bind(mainMod .. " + RIGHT", hl.dsp.window.move({ x = 10, y = 0, relative = true }))
hl.bind(mainMod .. " + UP", hl.dsp.window.move({ x = 0, y = -10, relative = true }))
hl.bind(mainMod .. " + DOWN", hl.dsp.window.move({ x = 0, y = 10, relative = true }))

hl.bind(mainMod .. " + CONTROL + A", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + CONTROL + F", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + CONTROL + D", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + CONTROL + S", hl.dsp.window.move({ direction = "down" }))

hl.bind(mainMod .. " + TAB", hl.dsp.window.cycle_next())

hl.bind(mainMod .. " + N", hl.dsp.window.pin())
hl.bind(mainMod .. " + F", hl.dsp.exec_cmd("killall -SIGUSR1 waybar"))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
for i = 1, 10 do
	local key = i % 10 -- 10 maps to key 0
	hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. " + CTRL + L", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + CTRL + H", hl.dsp.focus({ workspace = "e-1" }))
hl.bind(mainMod .. " + CTRL + E", hl.dsp.focus({ workspace = "emptym" }))

hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ workspace = "r+1" }))
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ workspace = "r-1" }))
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.window.move({ workspace = "emptym", follow = true }))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.window.move({ workspace = "emptym", follow = false }))
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.window.move({ monitor = "m+1", follow = true }))

-- Example special workspace (scratchpad)
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd(os.getenv("HOME") .. "/.local/bin/volume-notify.sh sink up 2"),
	{ locked = true, repeating = true }
)
hl.bind(
	"SHIFT + XF86AudioRaiseVolume",
	hl.dsp.exec_cmd(os.getenv("HOME") .. "/.local/bin/volume-notify.sh sink up 8"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd(os.getenv("HOME") .. "/.local/bin/volume-notify.sh sink down 2"),
	{ locked = true, repeating = true }
)
hl.bind(
	"SHIFT + XF86AudioLowerVolume",
	hl.dsp.exec_cmd(os.getenv("HOME") .. "/.local/bin/volume-notify.sh sink down 8"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd(os.getenv("HOME") .. "/.local/bin/volume-notify.sh sink toggle"),
	{ locked = true, repeating = true }
)
hl.bind(
	"CTRL + XF86AudioRaiseVolume",
	hl.dsp.exec_cmd(os.getenv("HOME") .. "/.local/bin/volume-notify.sh source up 2"),
	{ locked = true, repeating = true }
)
hl.bind(
	"CTRL + XF86AudioLowerVolume",
	hl.dsp.exec_cmd(os.getenv("HOME") .. "/.local/bin/volume-notify.sh source down 2"),
	{ locked = true, repeating = true }
)
hl.bind(
	"CTRL + XF86AudioMute",
	hl.dsp.exec_cmd(os.getenv("HOME") .. "/.local/bin/volume-notify.sh source toggle"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86MonBrightnessUp",
	hl.dsp.exec_cmd(os.getenv("HOME") .. "/.local/bin/brightness-notify.sh 10 up"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86MonBrightnessDown",
	hl.dsp.exec_cmd(os.getenv("HOME") .. "/.local/bin/brightness-notify.sh 10 down"),
	{ locked = true, repeating = true }
)

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("Pause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

hl.bind(mainMod .. " + U", hl.dsp.window.tag({ tag = "transluscent", window = "floating" }))
