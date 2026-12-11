-- Input
hl.config({
	input = {
		kb_layout = "us, ru",
		kb_options = "grp:alt_shift_toggle",

		follow_mouse = 2,
		sensitivity = 0,

		touchpad = {
			natural_scroll = true
		}
	}
})

hl.device({
	name = "mouse",
	sensitivity = -0.5
})

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
hl.gesture({ fingers = 3, direction = "up", action = "fullscreen" })
hl.gesture({ fingers = 3, direction = "down", action = "close" })
