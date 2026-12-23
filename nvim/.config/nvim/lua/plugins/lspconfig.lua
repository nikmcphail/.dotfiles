return {
	"mason-org/mason-lspconfig.nvim",
	lazy = false,
	event = { "BufReadPre", "BufNewFile" },
	dependencies = {
		{ "mason-org/mason.nvim", opts = {} },
		"neovim/nvim-lspconfig",
		"WhoIsSethDaniel/mason-tool-installer.nvim",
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
	end,
}
