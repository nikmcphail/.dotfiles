return {
	{ "nvim-mini/mini.pairs", version = false, opts = {} },
	{ "nvim-mini/mini.ai", version = false, opts = {} },
	{ "nvim-mini/mini.move", version = false, opts = {} },
	{ "nvim-mini/mini.statusline", version = false, opts = {} },
	{ "nvim-mini/mini.starter", version = false, opts = {} },
	{
		"nvim-mini/mini.clue",
		version = false,
		config = function()
			local miniclue = require("mini.clue")

			miniclue.setup({
				triggers = {
					-- Leader key
					{ mode = { "n", "x" }, keys = "<Leader>" },

					-- Bracket navigation
					{ mode = "n", keys = "[" },
					{ mode = "n", keys = "]" },

					-- Built-in Vim mappings
					{ mode = { "n", "x" }, keys = "g" },
					{ mode = { "n", "x" }, keys = '"' },
					{ mode = "n", keys = "f" },
				},

				clues = {
					-- Built-in Vim clues
					miniclue.gen_clues.square_brackets(),
					miniclue.gen_clues.g(),
					miniclue.gen_clues.registers(),

					-- Leader key groups
					{ mode = "n", keys = "<Leader>b", desc = "+Buffer" },
					{ mode = "n", keys = "<Leader>f", desc = "+Find" },
				},

				window = {
					delay = 300,
					config = {
						width = "auto",
						border = "rounded",
					},
				},
			})
		end,
	},
	{
		"nvim-mini/mini.tabline",
		version = false,
		opts = {},
	},
}
