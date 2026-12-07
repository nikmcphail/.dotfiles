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
				},
				clues = {
					miniclue.gen_clues.square_brackets(),
					miniclue.gen_clues.g(),
					miniclue.gen_clues.registers(),
				},
			})
		end,
	},
}
