return {
	'saghen/blink.cmp',
	lazy = false,
	dependencies = 'rafamadriz/friendly-snippets',
	version = '*',

	opts = {
		keymap = {
			preset        = 'none',

			['<C-space>'] = { 'show', 'hide' },
			['<C-e>']     = { 'hide' },
			['<C-y>']     = { 'select_and_accept' },

			['<Up>']      = { 'select_prev', 'fallback' },
			['<Down>']    = { 'select_next', 'fallback' },
			['<C-p>']     = { 'select_prev', 'fallback' },
			['<C-n>']     = { 'select_next', 'fallback' },

			['<C-b>']     = { 'scroll_documentation_up', 'fallback' },
			['<C-f>']     = { 'scroll_documentation_down', 'fallback' },
		},

		sources = {
			default = { 'lsp', 'path', 'snippets', 'buffer' },
			per_filetype = {
				markdown = { innerit_defaults = true}
			},
			providers = {
				lsp = {
					transform_items = function(ctx, items)
						local ok, flutter_icons = pcall(require, 'flutter-icons')
						if ok then
							return flutter_icons.transform_items(ctx, items)
						end
						return items
					end,
				},
			},
		},

		completion = {
			accept = {
				auto_brackets = {
					enabled = true,
				},
			},

			menu = {
				border = 'single',
				draw = {
					treesitter = {'lsp'}
				}
			},
			documentation = {
				auto_show = true,
				window = { border = 'single' }
			},
		},

		snippets = {
			preset = 'default'
		},
	},

	config = function(_, opts)
		require('blink.cmp').setup(opts)

		vim.api.nvim_set_hl(0, "BlinkCmpMenu", { fg = "#EAEAEA", bg = "#000000" })
		vim.api.nvim_set_hl(0, "BlinkCmpMenuBorder", { fg = "#444444", bg = "#000000" })
		vim.api.nvim_set_hl(0, "BlinkCmpDoc", { fg = "#EAEAEA", bg = "#000000" })
		vim.api.nvim_set_hl(0, "BlinkCmpDocBorder", { fg = "#444444", bg = "#000000" })
	end,
}
