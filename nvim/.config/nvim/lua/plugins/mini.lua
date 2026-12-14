return {
	{ "nvim-mini/mini.pairs", version = false, opts = {} },
	{
		"nvim-mini/mini.clue",
		version = false,
		config = function()
			local miniclue = require("mini.clue")

			miniclue.setup({
				triggers = {
					{ mode = { "n", "x" }, keys = "<Leader>" },
					{ mode = "n", keys = "[" },
					{ mode = "n", keys = "]" },
					{ mode = { "n", "x" }, keys = "g" },
					{ mode = { "n", "x" }, keys = '"' },
					{ mode = "n", keys = "f" },
				},
				clues = {
					miniclue.gen_clues.square_brackets(),
					miniclue.gen_clues.g(),
					miniclue.gen_clues.registers(),
					{ mode = "n", keys = "<Leader>f", desc = "+Find" },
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
