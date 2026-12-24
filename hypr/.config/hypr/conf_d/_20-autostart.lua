local home = os.getenv("HOME")

local services = {
	-- System utilities
	"dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP",
	"systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP",
	"awww-daemon",
	"swaync",
	"[workspace special:kitty silent] kitty --single-instance",

	-- Software
	{ "carla " .. home .. "/System/Configs/Carla/First.carxp", 1 },
	{ "mihomo-party",                                          2 },
	{ "proxyrun Telegram",                                     3 },
	{ "proxyrun vesktop",                                      3 },
	{ "feishin",                                               4 },
	{ "quickshell",                                            5 }
}

hl.on("hyprland.start", function()
	for _, entry in ipairs(services) do
		local is_delayed = type(entry) == "table"
		local cmd        = is_delayed and entry[1] or entry
		local delay      = is_delayed and entry[2]


		local shell_cmd = delay
			and string.format("sleep %d && %s &", delay, cmd)
			or (cmd .. " &")

		hl.exec_cmd(shell_cmd)
	end
end)
