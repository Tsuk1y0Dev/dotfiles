hl.config({
	general = {
		gaps_in          = 0,
		gaps_out         = 0,
		border_size      = 2,

		resize_on_border = true,
		allow_tearing    = false,
		layout           = "dwindle",

		col              = {
			active_border   = "rgb(a6faff)",
			inactive_border = "rgba(1a1a1aaa)"
		},
	},
	decoration = {
		rounding         = 6,
		rounding_power   = 4,

		inactive_opacity = 0.85,

		shadow           = {
			enabled = true,
			range = 15,
			render_power = 4,
			color = "rgba(000000ee)",
		},

		blur             = {
			enabled  = true,
			size     = 5,
			passes   = 3,
			vibrancy = 0.0,
			xray     = false
		}
	},
	animations = { enabled = false },

	dwindle = {
		preserve_split = true
	},

	misc = {
		force_default_wallpaper = -1,
		disable_hyprland_logo   = false,
		animate_manual_resizes  = false,
		animate_mouse_windowdragging = false
	}
})
