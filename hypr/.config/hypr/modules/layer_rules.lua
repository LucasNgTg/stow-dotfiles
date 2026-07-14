---------------------
---- LAYER RULES ----
---------------------

-- Waybar - https://github.com/TheFrankyDoll/win10-style-waybar/blob/main/waybar/config
hl.layer_rule({
	match = {
		namespace = "waybar",
	},
	blur = true,
	blur_popups = true,
	ignore_alpha = 0.5,
})

-- Swaync - https://github.com/zDyanTB/HyprNova/blob/master/documentation.md
hl.layer_rule({
	match = {
		namespace = "swaync-control-center",
	},
	blur = true,
	ignore_alpha = 0.5,
})

hl.layer_rule({
	match = {
		namespace = "swaync-notification-window",
	},
	blur = true,
	ignore_alpha = 0.5,
})

hl.layer_rule({
	match = {
		namespace = "wleave",
	},
	blur = true,
})
