local utils = require("luasnippets.utils")
local auto = {}

local tex_env = {
	{
		trig = "#gat",
		name = "gathered",
	},
	{
		trig = "#ali",
		name = "aligned",
	},
	{
		trig = "#arr",
		name = "array",
	},
	{
		trig = "#cas",
		name = "cases",
	},
	{
		trig = "#rca",
		name = "rcases",
	},
	{
		trig = "#mat",
		name = "matrix",
	},
	{
		trig = "#bma",
		name = "bmatrix",
	},
	{
		trig = "#vma",
		name = "vmatrix",
	},
}

for _, v in ipairs(tex_env) do
	table.insert(
		auto,
		s(
			{
				trig = v.trig,
				name = v.name,
				wordTrig = true,
				condition = function()
					return utils.is_math(false, false)
				end,
				priority = 10,
			},
			fmta(
				string.format(
					[[
          \begin{%s}
          <>
          \end{%s}
        ]],
					v.name,
					v.name
				),
				{ i(0) }
			)
		)
	)
end

return {}, auto
