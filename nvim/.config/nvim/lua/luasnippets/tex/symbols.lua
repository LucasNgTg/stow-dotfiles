local utils = require("luasnippets.utils")
local auto = {}

local symbols = {
  {
    trig = "\\A",
    name = "forall",
  },
  {
    trig = "<=",
    name = "leq",
  },
  {
    trig = ">=",
    name = "geq",
  },
  {
    trig = "<<",
    name = "ll",
  },
  {
    trig = ">>",
    name = "gg",
  },
  {
    trig = "=>",
    name = "implies",
  },
  {
    trig = "->",
    name = "to",
  },
  {
    trig = "@=",
    name = "equiv",
  },
  {
    trig = "!=",
    name = "neq",
  },
  {
    trig = "≃",
    name = "approx",
  },
  {
    trig = "@8",
    name = "infty",
  },
  {
    trig = "**",
    name = "cdot",
  },
  {
    trig = "xx",
    name = "times",
  },
  {
    trig = "!0",
    name = "varnothing",
  },
  {
    trig = "+-",
    name = "pm",
  },
}

for _, v in ipairs(symbols) do
  table.insert(
    auto,
    s({
      trig = v.trig,
      name = v.name,
      condition = function()
        return utils.is_math(false, true)
      end,
    }, {
      t("\\" .. v.name .. " "),
    })
  )
end

return {}, auto
