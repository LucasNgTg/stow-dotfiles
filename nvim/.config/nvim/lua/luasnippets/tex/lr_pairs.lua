local utils = require("luasnippets.utils")
local auto = {}

local tex_lr = {
	{
		trig = "@(",
		pairs = { "(", ")" },
		name = "left-right parentheses",
	},
	{
		trig = "@{",
		pairs = { "{", "}" },
		name = "left-right curly braces",
	},
	{
		trig = "@[",
		pairs = { "[", "]" },
		name = "left-right brackets",
	},
	{
		trig = "@|",
		pairs = { "|", "|" },
		name = "left-right pipes",
	},
	{
		trig = "@<",
		pairs = { "\\<", "\\>" },
		name = "left-right angles",
	},
}

for _, v in ipairs(tex_lr) do
	table.insert(
		auto,
		s({

			trig = v.trig,
			name = v.name,
			wordTrig = false,
			condition = function()
				return utils.is_math(false, false)
			end,
		}, fmt(
			string.format("\\left%s !? \\right%s!?", v.pairs[1], v.pairs[2]),
			{ i(1), i(0) },
			{ delimiters = "!?" }
		))
	)
end

return {}, auto
