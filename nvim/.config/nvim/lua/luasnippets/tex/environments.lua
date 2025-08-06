local utils = require("luasnippets.utils")
local auto = {}

-- https://github.com/L3MON4D3/LuaSnip/wiki/Cool-Snippets#tabular
local function arr_node(args)
	local tabs = {}
	local count
	table = args[1][1]:gsub("%s", ""):gsub("|", "")
	count = table:len()
	for j = 1, count do
		local iNode
		iNode = i(j)
		tabs[2 * j - 1] = iNode
		if j ~= count then
			tabs[2 * j] = t(" & ")
		end
	end
	return sn(nil, tabs)
end

local function rec_arr()
	return sn(nil, {
		c(1, {
			t({ "" }),
			sn(nil, { t({ "\\\\", "" }), d(1, arr_node, { ai[1] }), d(2, rec_arr, { ai[1] }) }),
		}),
	})
end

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

local table_env = {
	{
		trig = "#arr",
		name = "array",
	},
	{
		trig = "#tab",
		name = "tabular",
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

for _, v in ipairs(table_env) do
	table.insert(
		auto,
		s(
			{
				trig = v.trig,
				name = v.name,
			},
			fmta(
				string.format(
					[[
    \begin{%s}{<>}
    <><>
    \end{%s}
    ]],
					v.name,
					v.name
				),
				{
					i(1, "0"),
					d(2, arr_node, { 1 }, {}),
					d(3, rec_arr, { 1 }),
				}
			)
		)
	)
end

return {}, auto
