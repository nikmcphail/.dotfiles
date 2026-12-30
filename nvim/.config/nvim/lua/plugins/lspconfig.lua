return {
  "mason-org/mason-lspconfig.nvim",
  lazy = false,
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    { "mason-org/mason.nvim", opts = {} },
    "neovim/nvim-lspconfig",
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    {
      "artemave/workspace-diagnostics.nvim",
      opts = {
        filetypes = {},
      },
    },
  },
  config = function()
    require("mason-lspconfig").setup({
      ensure_installed = {
        "lua_ls",
        "fish_lsp",
        "bashls",
        "rust_analyzer",
        "zls",
      },
      automatic_installation = true,
    })

    require("mason-tool-installer").setup({
      ensure_installed = {
        "stylua",
        "gersemi",
        "clang-format",
        "prettier",
        "zlint",
      },
      run_on_start = true,
    })

    vim.lsp.config("lua_ls", {
      settings = {
        Lua = {
          diagnostics = {
            globals = { "hl" },
          },
          workspace = {
            checkThirdParty = false,
          },
        },
      },
    })

    vim.lsp.config("bashls", {
      filetypes = { "bash", "sh", "zsh" },
      settings = {
        bashIdle = {
          globPattern = vim.env.GLOB_PATTERN or "*@(.sh|.inc|.bash|.command|.zsh|zshrc|.zshrc)",
        },
      },
    })

    vim.lsp.config("*", {
      on_attach = function(client, bufnr)
        -- some clients support workspace diagnostics natively
        if client:supports_method("workspace/diagnostic", bufnr) then
          vim.lsp.buf.workspace_diagnostics({ client_id = client.id })
        else
          require("workspace-diagnostics").populate_workspace_diagnostics(client, bufnr)
        end
      end,
    })
  end,
}
