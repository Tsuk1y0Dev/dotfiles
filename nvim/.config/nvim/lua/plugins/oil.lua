return {
  "stevearc/oil.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  lazy = false,
  opts = {
    default_file_explorer = true,

    columns = {
      "icon",
    },

    delete_to_trash = true,

    view_options = {
      show_hidden = true,
    },

    keymaps = {
      ["q"] = "actions.preview",
    },
  },
}

