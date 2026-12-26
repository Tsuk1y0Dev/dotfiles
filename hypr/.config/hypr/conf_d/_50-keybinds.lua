-- Keybinds data

local shotDir = _G.cfg.screenshotDir
local mod = _G.cfg.mainKey
local lock_cmd =
"hyprlock --config ~/.config/hyprlock/Hyprlock-Styles/Style-1/hyprlock.conf"

-- Utility
local function shot(target)
	local fmt = "grimblast --notify copysave %s \"%s/$(date +'%%Y-%%m-%%d-%%H%%M%%S').png\""
	return string.format(fmt, target, shotDir)
end

local function toggleView(imode)
	return function()
		if imode ~= "float" then
			hl.dispatch(hl.dsp.window.fullscreen({ mode = imode, action = "toggle" }))
		else
			hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
		end
	end
end

local binds = {
	[mod] = {
		-- View mode control
		["D"] = toggleView("maximized"),
		["F"] = toggleView("fullscreen"),

		-- Special workspace triggers
		["M"] = hl.dsp.workspace.toggle_special("social"),
		["S"] = hl.dsp.workspace.toggle_special("stream"),
		["T"] = hl.dsp.workspace.toggle_special("tech"),

		-- Apps and session
		["E"]       = hl.dsp.exec_cmd(_G.cfg.terminal .. " -e " .. _G.cfg.fileManager),
		["Q"]       = hl.dsp.window.close(),
		["L"]       = hl.dsp.exec_cmd(lock_cmd),
		["RETURN"]  = hl.dsp.exec_cmd(_G.cfg.terminal),
		["SUPER_L"] =
		{ hl.dsp.exec_cmd("fuzzel --namespace=fuzzel"), { release = true } },
		["B"]       = hl.dsp.global( "quickshell:toggleBar" ),

		-- Window control modes
		["SEMICOLON"]  =
			{
				hl.dsp.window.resize({ x = -20, y = 0, relative = true }),
				{repeating = true}
			},
		["APOSTROPHE"] =
			{
				hl.dsp.window.resize({ x = 20, y = 0, relative = true }),
				{repeating = true}
			},

		-- Mouse window iteractions
		["mouse:272"] = { hl.dsp.window.drag(), { mouse = true } },
		["mouse:273"] = { hl.dsp.window.resize(), { mouse = true } },

		-- Mouse workspace navigation
		["mouse_down"] = hl.dsp.focus({ workspace = "e+1" }),
		["mouse_up"]   = hl.dsp.focus({ workspace = "e-1" }),
	},

	[mod .. " + SHIFT"] = {
		-- Move windows
		["left"]  = hl.dsp.window.move({ direction = "l" }),
		["right"] = hl.dsp.window.move({ direction = "r" }),
		["up"]    = hl.dsp.window.move({ direction = "u" }),
		["down"]  = hl.dsp.window.move({ direction = "d" }),

		-- Relocate windows to special workspaces
		["M"] = hl.dsp.window.move({ workspace = "special:social", follow = false }),
		["S"] = hl.dsp.window.move({ workspace = "special:stream", follow = false }),
		["T"] = hl.dsp.window.move({ workspace = "special:tech", follow = false }),
	},

	["SHIFT"] = {
		["PRINT"] = hl.dsp.exec_cmd(shot("screen")),
	},

	[mod .. " + ALT_L"] = {
		["SPACE"] = toggleView("float"),
	},

	["ALT_L"] = {
		-- Focus managment
		["H"] = hl.dsp.focus({ direction = "left" }),
		["L"] = hl.dsp.focus({ direction = "right" }),
		["K"] = hl.dsp.focus({ direction = "up" }),
		["J"] = hl.dsp.focus({ direction = "down" }),
	},

	[""] = {
		["PRINT"] = hl.dsp.exec_cmd(shot("area")),
		["ALT_R"] = hl.dsp.exec_cmd("swaync-client -t -sw"),

		-- Brightness and volume
		["XF86MonBrightnessUp"]   =
			{ hl.dsp.exec_cmd("brightnessctl s 5%+"), {repeating = true} },
		["XF86MonBrightnessDown"] =
			{ hl.dsp.exec_cmd("brightnessctl s 5%-"), {repeating = true} },
		["XF86AudioRaiseVolume"]  =
			{
				hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%+"),
				{repeating = true}
			},
		["XF86AudioLowerVolume"]  =
			{
				hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%-"),
				{repeating = true}
			},

		-- Media keys
		["XF86AudioMute"]    =
			hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
		["XF86AudioMicMute"] =
			hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
		["XF86AudioPlay"]    =
			hl.dsp.exec_cmd("playerctl play-pause"),
		["XF86AudioPause"]   =
			hl.dsp.exec_cmd("playerctl play-pause"),
		["XF86AudioNext"]    =
			hl.dsp.exec_cmd("playerctl next"),
		["XF86AudioPrev"]    =
			hl.dsp.exec_cmd("playerctl previous"),
	}
}

-- Main keybinding loop
for prefix, group in pairs(binds) do
	for key, entry in pairs(group) do
		local combo = (prefix == "") and key or (prefix .. " + " .. key)

		if type(entry) == "table" then
			hl.bind(combo, entry[1], entry[2])
		else
			hl.bind(combo, entry)
		end
	end
end

-- Workspaces loop
for i = 1, 10 do
	local key = i % 10
	hl.bind(mod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(mod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end
