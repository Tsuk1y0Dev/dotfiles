return {
	'echasnovski/mini.surround',
	version = false,
	config = function()
		require('mini.surround').setup({
			mappings = {
				add = 'sa',
				delete = 'sd',
				find = 'sf',
				find_left = 'sF',
				highlight = 'sh',
				replace = 'sr',

				suffix_last = 'l',
				suffix_next = 'n',
			},
			search_method = 'cover_or_next',
			silent = true
		})
	end
}
