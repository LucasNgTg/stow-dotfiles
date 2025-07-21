local utils = require("luasnippets.utils")
local auto = {}

local tex_fns = { "sin", "cos", "tan", "sec", "csc", "cot", "ce", "mathrm" }
local tex_fn_aliases = {
	{
		alias = "asin",
		fn = "arcsin",
	},
	{
		alias = "acos",
		fn = "arccos",
	},
	{
		alias = "atan",
		fn = "arctan",
	},
}

-- add literal functions
for _, v in ipairs(tex_fns) do
	table.insert(
		auto,
		s({
			trig = "\\" .. v,
			name = v,
			condition = function()
				return utils.is_math(false, false)
			end,
		}, fmta("\\" .. v .. "{<>}", { i(0) }))
	)
end

for _, v in ipairs(tex_fn_aliases) do
	table.insert(
		auto,
		s({
			trig = "\\" .. v.alias,
			name = v.fn,
			condition = function()
				return utils.is_math(false, false)
			end,
		}, fmta("\\" .. v.fn .. "{<>}", { i(0) }))
	)
end

return {}, auto
