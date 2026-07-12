local mainMod = "SUPER"

local width = 1368
local height = 768

local picture_normal = 0.38
local position_normal = 1 - picture_normal
local picture_small = 0.2
local position_small = 1 - picture_small

hl.window_rule({
	match = { title = "Picture-in-Picture" },
	float = true,
	no_blur = true,
	no_initial_focus = true,
	pin = true,
	keep_aspect_ratio = true,
	move = { "monitor_w-(monitor_w*" .. picture_normal .. ")", 0 },
	size = { "monitor_w*" .. picture_normal, "monitor_h*" .. picture_normal },
})

hl.bind(
  mainMod .. " + F12",
  hl.dsp.window.resize({
    x = width * picture_small,
    y = height * picture_small,
    window = "title:Picture-in-Picture",
  })
)
hl.bind(
  mainMod .. " + F12",
  hl.dsp.window.move({
    x = width * position_small,
    y = 0,
    window = "title:Picture-in-Picture",
  })
)
hl.bind(
  mainMod .. " + F12",
  hl.dsp.window.resize({
    x = width * picture_normal,
    y = height * picture_normal,
    window = "tag:picture_small",
  })
)
hl.bind(
  mainMod .. " + F12",
  hl.dsp.window.move({
    x = width * position_normal,
    y = 0,
    window = "tag:picture_small",
  })
)
hl.bind(mainMod .. " + F12", hl.dsp.window.tag({
  tag = "picture_small",
  window = "title:Picture-in-Picture",
}))
