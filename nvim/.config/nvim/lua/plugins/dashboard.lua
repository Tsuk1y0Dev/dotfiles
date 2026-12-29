return {
	"goolord/alpha-nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	event = "VimEnter",
	config = function()
		local alpha = require("alpha")
		local dashboard = require("alpha.themes.dashboard")

		local headers = {
			{
				[[  _____          _    _        ___  ]],
				[[ |_   _|__ _   _| | _/ |_   _ / _ \ ]],
				[[   | |/ __| | | | |/ / | | | | | | |]],
				[[   | |\__ \ |_| |   <| | |_| | |_| |]],
				[[   |_||___/\__,_|_|\_\_|\__, |\___/ ]],
				[[                        |___/       ]],
			},
			{
				[[  ▄▄▄▄▄▄▄                      ▄         ▄▄▄   ]],
				[[ █▀▀██▀▀▀▀                   ▄██       ▄██▀▀▀  ]],
				[[    ██               ▄▄    ▄█▀██       ██ ▄▀█▄ ]],
				[[    ██   ▄██▀█ ██ ██ ██ ▄█▀▀  ██  ██ ████   ██ ]],
				[[    ██   ▀███▄ ██ ██ ████     ██  ██▄████  ▄██ ]],
				[[    ▀██▄█▄▄██▀▄▀██▀█▄██ ▀█▄   ██ ▄▄▀██▀ ▀███▀  ]],
				[[                                    ██         ]],
				[[                                  ▀▀▀          ]],
			},
			{
				[[╭━━━━╮╱╱╱╱╭╮╱╱╭╮╱╱╱╱╭━━━╮]],
				[[┃╭╮╭╮┃╱╱╱╱┃┃╱╭╯┃╱╱╱╱┃╭━╮┃]],
				[[╰╯┃┃┣┻━┳╮╭┫┃╭╋╮┃╭╮╱╭┫┃┃┃┃]],
				[[╱╱┃┃┃━━┫┃┃┃╰╯╯┃┃┃┃╱┃┃┃┃┃┃]],
				[[╱╱┃┃┣━━┃╰╯┃╭╮┳╯╰┫╰━╯┃╰━╯┃]],
				[[╱╱╰╯╰━━┻━━┻╯╰┻━━┻━╮╭┻━━━╯]],
				[[╱╱╱╱╱╱╱╱╱╱╱╱╱╱╱╱╭━╯┃     ]],
				[[╱╱╱╱╱╱╱╱╱╱╱╱╱╱╱╱╰━━╯     ]],
			}
		}

		math.randomseed(os.time())
		dashboard.section.header.val = headers[math.random(#headers)]
		dashboard.section.header.opts = { position = "center", hl = "Statement" }

		dashboard.section.buttons.val = {
			dashboard.button("n", "New file", ":ene <BAR> startinsert <CR>"),
			dashboard.button("f", "Find file", ":Telescope find_files <CR>"),
			dashboard.button("r", "Recent files", ":Telescope oldfiles <CR>"),
			dashboard.button("t", "Terminal", ":terminal <CR>"),
			dashboard.button("c", "Configuration", ":e " .. vim.fn.stdpath("config") .. "<CR>"),
			dashboard.button("q", "Quit", ":qa<CR>"),
		}

		for _, button in ipairs(dashboard.section.buttons.val) do
			button.opts.hl_shortcut = "Type"
			button.opts.hl = "Identifier"
		end

		local quotes = {
			"The moon illuminates the cold steel.",
			"Moonlight cuts through the dark void.",
			"Silence in the night, code in the dark.",
		}
		dashboard.section.footer.val = quotes[math.random(#quotes)]
		dashboard.section.footer.opts = { position = "center", hl = "Comment" }

		local config = {
			layout = {
				{ type = "padding", val = 8 },
				dashboard.section.header,
				{ type = "padding", val = 2 },
				dashboard.section.buttons,
				{ type = "padding", val = 2 },
				dashboard.section.footer,
			},
			opts = { margin = 5 }
		}

		vim.opt.shortmess:append("I")
		alpha.setup(config)
	end
}

