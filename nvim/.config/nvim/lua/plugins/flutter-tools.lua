return {
  'nvim-flutter/flutter-tools.nvim',
  lazy = false,
  dependencies = {
    'nvim-lua/plenary.nvim',
    'stevearc/dressing.nvim', 
  },
  config = function()
    require("flutter-tools").setup({
      ui = { border = "rounded" },
      widget_guides = { enabled = true },
      closing_labels = { enabled = true },
      lsp = {
        color_render = true,
      }
    })

    vim.keymap.set('n', '<F5>', ':FlutterRun<CR>', { desc = "Flutter Run" })
    vim.keymap.set('n', '<F6>', ':FlutterReload<CR>', { desc = "Flutter Hot Reload" })
    vim.keymap.set('n', '<F7>', ':FlutterRestart<CR>', { desc = "Flutter Hot Restart" })
  end,
}

