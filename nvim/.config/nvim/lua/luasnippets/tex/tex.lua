local utils = require("luasnippets.utils")
local auto = {}

local common_triggers = {
	"(\\?[%w]+\\?^%w)",
	"(\\?[%w]+\\?_%w)",
	"(\\?[%w]+\\?^{%w*})",
	"(\\?[%w]+\\?_{%w*})",
	"(\\?%w+)",
	"%((.*)%)",
}

local vector_triggers = {
	"([%a]),%.",
	"([%a]_{.*}),%.",
	"([%a]_.),%.",
}

local misc_snip = {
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
	s({
		trig = "<=",
		name = "leq",
		condition = function()
			return utils.is_math(true, true)
		end,
	}, { t("\\leq ") }),
	s({
		trig = ">=",
		name = "geq",
		condition = function()
			return utils.is_math(true, true)
		end,
	}, { t("\\geq ") }),
	s({
		trig = "<<",
		name = "leq",
		condition = function()
			return utils.is_math(true, true)
		end,
	}, { t("\\ll ") }),
	s({
		trig = ">>",
		name = "gg",
		condition = function()
			return utils.is_math(true, true)
		end,
	}, { t("\\gg ") }),
	s({
		trig = "=>",
		name = "implies",
		condition = function()
			return utils.is_math(true, true)
		end,
	}, { t("\\implies ") }),
	s({
		trig = "->",
		name = "to",
		condition = function()
			return utils.is_math(true, true)
		end,
	}, { t("\\to ") }),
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
	s({
		trig = "@=",
		name = "equiv",
		condition = function()
			return utils.is_math(false, false)
		end,
	}, { t("\\equiv ") }),
	s({
		trig = "!=",
		name = "not equal",
		condition = function()
			return utils.is_math(false, false)
		end,
	}, { t("\\neq ") }),
	s({
		trig = "≃",
		name = "approx",
		condition = function()
			return utils.is_math(false, false)
		end,
	}, { t("\\approx ") }),
	s(
		{
			trig = "&=",
			name = "aligned equal",
			condition = function()
				return utils.is_math(false, false)
					and vim.fn.col(".") == vim.fn.col("$")
			end,
		},
		fmta("&= <> \\\\<>", {
			i(1),
			i(0),
		})
	),
	s({
		trig = "@8",
		name = "infinity",
		condition = function()
			return utils.is_math(false, false)
		end,
	}, { t("\\infty") }),
	s({
		trig = "**",
		name = "cdot",
		condition = function()
			return utils.is_math(true, false)
		end,
	}, { t("\\cdot") }),
	s({
		trig = "xx",
		name = "cross",
		condition = function()
			return utils.is_math(true, false)
		end,
	}, { t("\\times") }),
	s({
		trig = "@sq",
		name = "square root",
		condition = function()
			return utils.is_math(true, false)
		end,
	}, fmta("\\sqrt{<>}<>", { i(1), i(0) })),
	s({
		trig = "@nr",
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
	s(
		{
			trig = "@-",
			name = "hline",
			condition = function()
				return utils.is_math(true, true)
			end,
		},
		fmta(
			[[
      \\hline
      <>
      ]],
			{ i(0) }
		)
	),
	s({
		trig = "@ru",
		name = "xrightarrow under and over",
		condition = function()
			return utils.is_math(true, true)
		end,
	}, fmta("\\xrightarrow[<>]{<>}<>", { i(1), i(2), i(0) })),
	s({
		trig = "@ro",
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
	}, fmta("\\lim_{<> \\to <>} ", { i(1, "x"), i(2, "\\infty") })),
	s({
		trig = "ddx",
		name = "d/dx",
		condition = function()
			return utils.is_math(true, true)
		end,
	}, fmta("\\frac{d<>}{d<>}", { i(1, "y"), i(2, "x") })),
}

-- add misc snippets
for _, v in ipairs(misc_snip) do
	table.insert(auto, v)
end

-- add fraction snippets
for _, trig in ipairs(common_triggers) do
	table.insert(
		auto,
		s(
			{
				trig = trig .. "/",
				name = "auto fraction",
				regTrig = true,
				wordTrig = false,
				condition = function()
					return utils.is_math(true, false)
				end,
			},
			fmta("\\frac{<>}{<>}<>", {
				f(function(_, snip)
					return snip.captures[1]
				end),
				i(1),
				i(0),
			})
		)
	)
end

-- add underset snippets
for _, trig in ipairs(common_triggers) do
	table.insert(
		auto,
		s(
			{
				trig = trig .. "_]",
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
