local utils = require("luasnippets.utils")
local auto = {}

local sets = {
	{
		trig = "\\R",
		name = "Reals",
		symbol = "R",
	},
	{
		trig = "\\N",
		name = "Naturals",
		symbol = "N",
	},
	{
		trig = "\\Z",
		name = "Integers",
		symbol = "Z",
	},
	{
		trig = "\\C",
		name = "Complex",
		symbol = "C",
	},
  {
    trig = "\\Q",
    name = "Rationals",
    symbol = "Q",
  }
}

for _, v in ipairs(sets) do
	table.insert(
		auto,
		s({
			trig = v.trig,
			name = v.name,
			condition = function()
				return utils.is_math(true, true)
			end,
		}, { t("\\mathbb{" .. v.symbol .. "}") })
	)
end

return {}, auto
