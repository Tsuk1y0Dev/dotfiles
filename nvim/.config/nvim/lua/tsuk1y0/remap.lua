vim.g.mapleader = " "
vim.keymap.set("n", "<leader>e", "<CMD>Oil<CR>")
vim.keymap.set("i", "<C-c>", "<Esc>")

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

vim.keymap.set("n", "J", "mzJ`z")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")


vim.keymap.set("x", "<leader>p", "\"_dP")
vim.keymap.set("n", "<leader>P", "\"+p")
vim.keymap.set({"n", "v"}, "<leader>y", "\"+y")
vim.keymap.set({"n", "v"}, "<leader>Y", "\"+Y")

vim.keymap.set('n', '<C-Up>',    '<cmd>resize +1<CR>')
vim.keymap.set('n', '<C-Down>',  '<cmd>resize -1<CR>')
vim.keymap.set('n', '<C-Left>',  '<cmd>vertical resize -1<CR>')
vim.keymap.set('n', '<C-Right>', '<cmd>vertical resize +1<CR>')

vim.keymap.set('n', '<C-d>', '<C-d>zz')
vim.keymap.set('n', '<C-u>', '<C-u>zz')

-- Autorun current file
vim.keymap.set('n', '<F10>', function()
	vim.cmd('write')

	local file_dir = vim.fn.expand('%:p:h')
	local file_name = vim.fn.expand('%:t')
	local file_base = vim.fn.expand('%:t:r')
	local ext = vim.fn.expand('%:e')

	local run_commands = {
		py = "python3 " .. file_name,
		pas = "fpc " .. file_name .. " && ./" .. file_base,
		cpp = "g++ " .. file_name .. " -o " .. file_base .. " && ./" .. file_base,
		c = "gcc " .. file_name .. " -o " .. file_base .. " && ./" .. file_base,
	}

	local cmd = run_commands[ext]

	if cmd then
		vim.cmd(string.format("lcd %s | rightbelow vsplit +terminal", vim.fn.fnameescape(file_dir)))
		vim.api.nvim_chan_send(vim.b.terminal_job_id, cmd .. "\n")
		vim.cmd('startinsert')
	else
		print("No run command configured for extension: ." .. ext)
	end
end, { silent = true, desc = "Save and run current file" })

local term_buf = nil
local term_win = nil

function ToggleDefaultTerminal()
  if term_win and vim.api.nvim_win_is_valid(term_win) then
    vim.api.nvim_win_close(term_win, term_buf)
    term_win = nil
  else
    vim.cmd("botright 12split")
    term_win = vim.api.nvim_get_current_win()

    if term_buf and vim.api.nvim_buf_is_valid(term_buf) then
      vim.api.nvim_win_set_buf(term_win, term_buf)
    else
      vim.cmd("terminal")
      term_buf = vim.api.nvim_get_current_buf()
      vim.wo.number = false
      vim.wo.relativenumber = false
      vim.wo.signcolumn = "no"
    end
    vim.cmd("startinsert")
  end
end

vim.keymap.set({ "n", "t" }, "<C-\\>", "<cmd>lua ToggleDefaultTerminal()<CR>", { desc = "Toggle Inbuilt Terminal" })

vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]], { desc = "Terminal Escape" })


