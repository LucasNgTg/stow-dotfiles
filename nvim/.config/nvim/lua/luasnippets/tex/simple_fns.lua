local utils = require("luasnippets.utils")
local auto = {}

local tex_fns = { "sin", "cos", "tan", "sec", "csc", "cot", "ce", "ln", "log" }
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
	{
		alias = "sq",
		fn = "sqrt",
	},
	{
		alias = "rm",
		fn = "mathrm",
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
		}, fmta("\\" .. v .. "{<>}<>", { i(1), i(0) }))
	)
end

-- add functions with aliases
for _, v in ipairs(tex_fn_aliases) do
	table.insert(
		auto,
		s({
			trig = "\\" .. v.alias,
			name = v.fn,
			condition = function()
				return utils.is_math(false, false)
			end,
		}, fmta("\\" .. v.fn .. "{<>}<>", { i(1), i(0) }))
	)
end

return {}, auto
