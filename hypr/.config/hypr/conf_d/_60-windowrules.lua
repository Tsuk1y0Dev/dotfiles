-- Window rules
hl.window_rule({
	name           = "suppress-maximize-events & no_anim",
	match          = { class = ".*" },
	suppress_event = "maximize",
	no_anim        = true,
})

hl.window_rule({
	name = "fix-xwayland-drags",
	match = {
		class      = "^$",
		title      = "^$",
		xwayland   = true,
		float      = true,
		fullscreen = false,
		pin        = false,
	},
	no_focus = true,
})

hl.window_rule({
	name  = "flutter-apps",
	match = { class = "^com\\.example\\..*" },
	float = true,
	size  = { 412, 915 },
})

hl.window_rule({
	name   = "force-opaque",
	match  = { class = "^(librewolf|rofi)$" },
	opaque = true,
})

hl.window_rule({
	name   = "lsp-plugins-center",
	match  = { title = "^LSP .* \\(GUI\\)$" },
	float  = true,
	center = true,
})

hl.window_rule({
	name        = "waydroid-fullscreen",
	match       = { class = "^waydroid$", fullscreen = true },
	border_size = 0,
	no_shadow   = true,
})

-- Special workspace assignments
hl.window_rule({
	name      = "ws-tech",
	match     = { class = "^(feishin|Spotify|carla|mihomo-party)$" },
	workspace = "special:tech silent",
})

hl.window_rule({
	name      = "ws-social",
	match     = { class = "^([Vv]esktop|org\\.telegram\\.desktop)$" },
	workspace = "special:social silent",
})

-- Layer rules
hl.layer_rule({
	name  = "fuzzel-blur",
	match = { namespace = "^fuzzel$" },
	dim_around = true
}) -- blur doesn't work yet, so dim_around here :(

hl.layer_rule({
	name    = "no_anim",
	match   = { namespace = ".*" },
	no_anim = true
})

