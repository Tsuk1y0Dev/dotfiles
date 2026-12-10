-- Variables
local home = os.getenv("HOME")

_G.cfg = {
	mainMod = "SUPER",
	terminal = "kitty --single-instance",
	fileManager = "yazi",
	screenshotDir = home .. "/Media/Screenshots",

	is_author_system = true,

	autostart = {
		-- System utilities
		{ cmd = "dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP" },
		{ cmd = "systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP" },
		{ cmd = "awww-daemon" },
		{ cmd = "swaync" },

		-- Personal Software
		{ cmd = "carla " .. home .. "/System/Configs/Carla/First.carxp",                           delay = 1, personal = true },
		{ cmd = "mihomo-party",                                                                    delay = 2, personal = true },
		{ cmd = "proxyrun Telegram",                                                               delay = 3, personal = true },
		{ cmd = "proxyrun vesktop",                                                                delay = 3, personal = true },
		{ cmd = "feishin",                                                                         delay = 4, personal = true },
		{ cmd = "[workspace special:kitty silent] kitty --single-instance"}
	}
}
