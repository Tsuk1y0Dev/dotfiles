return {
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      "williamboman/mason.nvim",
      "williamboman/mason-lspconfig.nvim",
    },
    config = function()
      require("mason").setup({
        ui = {
          border = "single",
          icons = {
            package_installed = "✓",
            package_pending = "➜",
            package_uninstalled = "✗"
          }
        }
      })

      require("mason-lspconfig").setup({
        ensure_installed = {
          "lua_ls",
          "clangd",
          "ts_ls",
          "html",
          "cssls",
          "intelephense",
		  "marksman"
        },
        automatic_installation = true,
      })

      vim.api.nvim_create_autocmd('LspAttach', {
        group = vim.api.nvim_create_augroup('UserLspConfig', {}),
        callback = function(ev)
          local opts = { buffer = ev.buf }
          vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)
          vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
          vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
          vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
          vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
          vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)
          vim.keymap.set({ 'n', 'v' }, '<leader>ca', vim.lsp.buf.code_action, opts)
          vim.keymap.set('n', '<leader>f', function()
            vim.lsp.buf.format { async = true }
          end, opts)
        end,
      })

      vim.diagnostic.config({
        virtual_text = { prefix = '●', spacing = 4 },
        signs = true,
        underline = true,
        update_in_insert = false,
        severity_sort = true,
        float = {
          focused = false,
          style = "minimal",
          border = "single",
          source = "always",
          header = "",
          prefix = "",
        },
      })

      local orig_floating_preview = vim.lsp.util.open_floating_preview
      function vim.lsp.util.open_floating_preview(contents, syntax, opts, ...)
        opts = opts or {}
        opts.border = opts.border or "single"
        return orig_floating_preview(contents, syntax, opts, ...)
      end

      vim.lsp.config('lua_ls', {
        settings = { Lua = { diagnostics = { globals = { 'vim' } } } }
      })
      vim.lsp.config('clangd', {})
      vim.lsp.config('html', {})
      vim.lsp.config('cssls', {})
      vim.lsp.config('intelephense', {})
      vim.lsp.config('ts_ls', {})

      vim.lsp.config('qmlls', {
        cmd = { "qmlls", "-E" },
        filetypes = { "qml", "qmljs" },
        root_markers = { ".qmlls.ini", "shell.qml", "qmldir", ".git" },
      })

	  vim.lsp.config('marksman', {})

      local servers = {
        "lua_ls",
        "clangd",
        "html",
        "cssls",
        "intelephense",
        "ts_ls",
        "qmlls",
		"marksman"
      }
      for _, server in ipairs(servers) do
        vim.lsp.enable(server)
      end
    end,
  }
}

