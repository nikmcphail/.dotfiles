return {
	"mason-org/mason-lspconfig.nvim",
	event = { "BufReadPre", "BufNewFile" },
	dependencies = {
		"mason-org/mason.nvim",
		"neovim/nvim-lspconfig",
	},
	opts = {
		ensure_installed = {
			"lua_ls",
			"fish_lsp",
			"bashls",
			"stylua",
			"rust_analyzer",
		},
		automatic_installations = true,
	},
}
