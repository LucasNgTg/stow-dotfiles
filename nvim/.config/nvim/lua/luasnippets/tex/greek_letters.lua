local utils = require("luasnippets.utils")
local auto = {}

local greek_letters = {
	{
		alias = "a",
		letter = "alpha",
	},
	{
		alias = "b",
		letter = "beta",
	},
	{
		alias = "g",
		letter = "gamma",
	},
	{
		alias = "d",
		letter = "delta",
	},
	{
		alias = "e",
		letter = "epsilon",
	},
	{
		alias = "z",
		letter = "zeta",
	},
	{
		alias = "h",
		letter = "eta",
		skip_upper = true,
	},
	{
		alias = "q",
		letter = "theta",
	},
	{
		alias = "i",
		letter = "iota",
	},
	{
		alias = "k",
		letter = "kappa",
	},
	{
		alias = "l",
		letter = "lambda",
	},
	{
		alias = "m",
		letter = "mu",
	},
	{
		alias = "n",
		letter = "nu",
	},
	{
		alias = "x",
		letter = "xi",
	},
	{
		alias = "p",
		letter = "pi",
	},
	{
		alias = "r",
		letter = "rho",
	},
	{
		alias = "s",
		letter = "sigma",
	},
	{
		alias = "t",
		letter = "tau",
	},
	{
		alias = "u",
		letter = "upsilon",
	},
	{
		alias = "f",
		letter = "phi",
	},
	{
		alias = "c",
		letter = "chi",
	},
	{
		alias = "y",
		letter = "psi",
	},
	{
		alias = "w",
		letter = "omega",
	},
}

for _, v in ipairs(greek_letters) do
	table.insert(
		auto,
		s({
			trig = "@" .. v.alias,
			name = v.letter,
			condition = function()
				return utils.is_math(false, false)
			end,
		}, { t("\\" .. v.letter) })
	)

	if not v.skip_upper then
		local letter_upper = v.letter:gsub("^%l", v.letter.upper)

		table.insert(
			auto,
			s({
				trig = "@" .. v.alias:upper(),
				name = letter_upper,
				condition = function()
					return utils.is_math(false, false)
				end,
			}, { t("\\" .. letter_upper) })
		)
	end
end

return {}, auto
