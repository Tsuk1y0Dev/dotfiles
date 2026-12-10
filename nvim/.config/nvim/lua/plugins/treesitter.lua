return {
	'nvim-treesitter/nvim-treesitter',
	lazy = false,
	build = ':TSUpdate',
	opts = {
		ensure_installed = {
			"help",
			"lua",
			"vim",
			"vimdoc",
			"query",
			"bash",
			"markdown",
			"markdown_inline",
			"hyprlang",
			"python",
			"dart",
			"javascript",
			"cpp",
			"typescript",
			"html",
			"css",
			"pascal",
			"c"
		},

		auto_install = true,

		highlight = {
			enable = true,
			additional_vim_regex_highlighting = false,
		},

		autotag = {
			enable = true,
		},

		incremental_selection = {
			enable = true,
			keymaps = {
				init_selection = "<CR>",
				node_incremental = "<CR>",
				scope_incremental = "<bs>",
				node_decremental = "<bs>",
			},
		},
	},
	config = function(_, opts)
		require('nvim-treesitter.config').setup(opts)
	end,
}
