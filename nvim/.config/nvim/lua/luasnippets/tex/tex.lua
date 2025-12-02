local utils = require("luasnippets.utils")

local common_captures = {
  "(%d+,%d+)",
  "(%d+.%d+)",
	"(\\?[%w]+\\?^%w)",
	"(\\?[%w]+\\?_%w)",
	"(\\?[%w]+\\?^%b{})",
	"(\\?[%w]+\\?_%b{})",
	"(\\?%w+)",
	"(\\[%w]+%b{})",
	"(\\[%w]+%b{}%b{})",
	"(%b())",
}

local common_triggers = {
	{
		trig = "/",
		name = "auto fraction",
		snip = "\\frac{<>}{<>}<>",
	},
	{
		trig = ":/",
		name = "auto binomial",
		snip = "\\binom{<>}{<>}<>",
	},
}

local vector_triggers = {
	"([%a]),%.",
	"([%a]_%b{}),%.",
	"([%a]_.),%.",
}

local auto = {
	s({
		trig = "_-",
		name = "subscript parentheses",
		wordTrig = false,
		condition = function()
			return utils.is_math(false, false)
		end,
	}, fmta("_{(<>)}<>", { i(1), i(0) })),
	s(
		{
			trig = "#beg",
			name = "generic environment",
			condition = function()
				return utils.is_math(true, true)
			end,
		},
		fmta(
			[[
  \begin{<>}
  <>
  \end{<>}
  ]],
			{ i(1), i(0), rep(1) }
		)
	),
	s(
		{
			trig = "([%a])(%d)",
			name = "auto subscript",
			regTrig = true,
			condition = function()
				return utils.is_math(false, true)
			end,
		},
		{ f(function(_, snip)
			return string.format("%s_{%s}", snip.captures[1], snip.captures[2])
		end, {}) },
		{ i(0) }
	),
	s({
		trig = "__",
		name = "subscript",
		wordTrig = false,
		condition = function()
			return utils.is_math(false, false)
		end,
	}, fmta("_{<>}<>", { i(1), i(0) })),
	s({
		trig = "^",
		name = "superscript",
		wordTrig = false,
		condition = function()
			return utils.is_math(false, false)
		end,
	}, fmta("^{<>}<>", { i(1), i(0) })),
	s({
		trig = "t̂",
		name = "superscript parentheses",
		wordTrig = false,
		regTrig = true,
		condition = function()
			return utils.is_math(false, false)
		end,
	}, fmta("^{(<>)}<>", { i(1), i(0) })),
	s(
		{
			trig = "//",
			name = "fraction",
			condition = function()
				return utils.is_math(true, false)
			end,
		},
		fmta("\\frac{<>}{<>}<>", {
			i(1),
			i(2),
			i(0),
		})
	),
	s(
		{
			trig = "(.)SI",
			name = "unit",
			wordTrig = false,
			regTrig = true,
			condition = function()
				return utils.is_math(true, false)
			end,
		},
		fmta("<>~\\mathrm{<>}<>", {
			f(function(_, snip)
				return snip.captures[1]
			end),
			i(1),
			i(0),
		})
	),
	s(
		{
			trig = "&=",
			name = "aligned equal",
			condition = function()
				return utils.is_math(false, false) and vim.fn.col(".") == vim.fn.col("$")
			end,
		},
		fmta("&= <> \\\\<>", {
			i(1),
			i(0),
		})
	),
	s({
		trig = "\\nr",
		name = "n root",
		condition = function()
			return utils.is_math(true, false)
		end,
	}, fmta("\\sqrt[<>]{<>}<>", { i(1), i(2), i(0) })),
	s({
		trig = "tt",
		name = "text",
		condition = function()
			return utils.is_math(true, false)
		end,
	}, fmta("\\text{<>}<>", { i(1), i(0) })),
	s({
		trig = "@-",
		name = "hline",
		condition = function()
			return utils.is_math(true, true)
		end,
	}, t("\\hline")),
	s({
		trig = "\\ru",
		name = "xrightarrow under and over",
		condition = function()
			return utils.is_math(true, true)
		end,
	}, fmta("\\xrightarrow[<>]{<>}<>", { i(1), i(2), i(0) })),
	s({
		trig = "\\ro",
		name = "xrightarrow over",
		condition = function()
			return utils.is_math(true, true)
		end,
	}, fmta("\\xrightarrow{<>}<>", { i(1), i(0) })),
	s({
		trig = "summ",
		name = "sum",
		condition = function()
			return utils.is_math(true, true)
		end,
	}, fmta("\\sum_{<> = <>}^{<>} <>", { i(1, "n"), i(2, "1"), i(3, "\\infty"), i(4, "a_n z^n") })),
	s({
		trig = "prodd",
		name = "prod",
		condition = function()
			return utils.is_math(true, true)
		end,
	}, fmta("\\prod_{<> = <>}^{<>} <>", { i(1, "n"), i(2, "1"), i(3, "\\infty"), i(4, "a_n z^n") })),
	s({
		trig = "limm",
		name = "lim",
		condition = function()
			return utils.is_math(true, true)
		end,
	}, fmta("\\lim_{<> \\to <>}<> ", { i(1, "x"), i(2, "\\infty"), i(0) })),
	s({
		trig = "ddx",
		name = "d/dx",
		condition = function()
			return utils.is_math(true, true)
		end,
	}, fmta("\\frac{d<>}{d<>}<>", { i(1, "y"), i(2, "x"), i(0) })),
	s(
		{
			trig = "log(%w+) ",
			name = "log",
			wordTrig = false,
			regTrig = true,
			condition = function()
				return utils.is_math(true, true)
			end,
		},
		fmta("\\log_{<>}{<>}<>", {
			f(function(_, snip)
				return snip.captures[1]
			end),
			i(1),
			i(0),
		})
	),
	s({
		trig = "°",
		name = "degree",
		condition = function()
			return utils.is_math(false, false)
		end,
	}, { t("^{\\circ}") }),
}

-- add common snippets
for _, trig in ipairs(common_triggers) do
	for _, capt in ipairs(common_captures) do
		table.insert(
			auto,
			s(
				{
					trig = capt .. trig.trig,
					name = trig.name,
					regTrig = true,
					wordTrig = false,
					condition = function()
						return utils.is_math(true, false)
					end,
				},
				fmta(trig.snip, {
					f(function(_, snip)
						if capt == "(%b())" then
							return string.sub(snip.captures[1], 2, -2)
						end
						return snip.captures[1]
					end),
					i(1),
					i(0),
				})
			)
		)
	end
end

for _, capt in ipairs(common_captures) do
	table.insert(
		auto,
		s(
			{
				trig = capt .. "_]",
				name = "auto underset",
				regTrig = true,
				wordTrig = false,
				condition = function()
					return utils.is_math(true, false)
				end,
			},
			fmta("\\underset{<>}{<>}<>", {
				i(1),
				f(function(_, snip)
					if capt == "(%b())" then
						return string.sub(snip.captures[1], 2, -2)
					end
					return snip.captures[1]
				end),
				i(0),
			})
		)
	)
end

-- add vector snippets
for _, trig in ipairs(vector_triggers) do
	table.insert(
		auto,
		s(
			{
				trig = trig,
				name = "auto vector",
				regTrig = true,
			},
			{ f(function(_, snip)
				return string.format("\\overrightarrow{%s} ", snip.captures[1])
			end, {}) },
			{ i(0) }
		)
	)
end

return {}, auto
