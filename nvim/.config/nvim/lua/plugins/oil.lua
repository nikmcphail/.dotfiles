return {
  {
    "stevearc/oil.nvim",
    ---@module 'oil'
    ---@type oil.SetupOpts
    opts = {
      default_file_explorer = true,
      view_options = {
        show_hidden = true,
      },
      columns = {
        "icon",
        "permissions",
        "size",
        "mtime",
      },
    },
    dependencies = { { "nvim-mini/mini.icons", opts = {} } },
    keys = {
      {
        "-",
        function()
          require("oil").open_float()
        end,
        desc = "Open Oil (floating)",
      },
      {
        "_",
        function()
          require("oil").open()
        end,
        desc = "Open Oil",
      },
    },
    lazy = false,
  },
  {
    "malewicz1337/oil-git.nvim",
  },
}
