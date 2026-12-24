return {
  {
    "folke/todo-comments.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = {},
  },
  {
    "folke/noice.nvim",
    event = "VeryLazy",
    opts = {},
    dependencies = {
      "MunifTanjim/nui.nvim",
      "rcarriga/nvim-notify",
    },
  },
  {
    "folke/twilight.nvim",
    keys = { { "<leader>tt", "<cmd>Twilight<cr>", desc = "Toggle Twilight" } },
    opts = { expand = { "function", "method" } },
  },
}
