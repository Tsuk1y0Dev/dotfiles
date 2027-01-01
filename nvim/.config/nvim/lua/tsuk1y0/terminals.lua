local M = {}

local terminals = {
	main = { buf = nil, win = nil, cmd = "botright 12split", persist = false },
	side = { buf = nil, win = nil, cmd = "botright 65vsplit", persist = true },
}


function M.toggle(name)
	local term = terminals[name]
	if not term then return end

	if term.win and vim.api.nvim_win_is_valid(term.win) then
		vim.api.nvim_win_close(term.win, true)
		term.win = nil

		if not term.persist and term.buf and vim.api.nvim_buf_is_valid(term.buf) then
			vim.api.nvim_buf_delete(term.buf, { force = true })
			term.buf = nil
		end
		return
	end

	vim.cmd(term.cmd)
	term.win = vim.api.nvim_get_current_win()

	if term.persist and term.buf and vim.api.nvim_buf_is_valid(term.buf) then
		vim.api.nvim_win_set_buf(term.win, term.buf)
	else
		vim.cmd("terminal")
		term.buf = vim.api.nvim_get_current_buf()
	end

	vim.cmd("startinsert")
end

function M.setup()
	vim.keymap.set("t", "<Esc><Esc>", [[<C-\><C-n>]], { desc = "Terminal Escape" })
	vim.keymap.set("t", "<C-h>", [[<C-\><C-n><C-w>h]])
	vim.keymap.set("t", "<C-j>", [[<C-\><C-n><C-w>j]])
	vim.keymap.set("t", "<C-k>", [[<C-\><C-n><C-w>k]])
	vim.keymap.set("t", "<C-l>", [[<C-\><C-n><C-w>l]])

	vim.keymap.set({ "n", "t" }, "<C-\\>", function()
		M.toggle("main")
	end, { desc = "Toggle main terminal" })

	vim.keymap.set({ "n", "t", "i" }, "<C-t>", function()
		M.toggle("side")
	end, { desc = "Toggle side terminal" })

	vim.api.nvim_create_autocmd("TermClose", {
		callback = function(args)
			if args.buf == terminals.main.buf then
				vim.schedule(function()
					if vim.api.nvim_buf_is_valid(args.buf) then
						vim.api.nvim_buf_delete(args.buf, { force = true })
					end
					terminals.main.buf = nil
					terminals.main.win = nil
				end)
			end
		end,
	})
end

return M
