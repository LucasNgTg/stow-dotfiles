-- Condition: Check if trig is at beginning of line excluding indentation
local function is_beginning_of_line(strlen)
	if vim.fn.strlen(vim.fn.getline(".")) - vim.fn.indent(vim.fn.line(".")) == strlen then
		return true
	end
	return false
end

-- Get bullet type to use
local function get_bullet()
	local bullets = { "-", "*" }
	local curr_line = vim.fn.line(".")
	local prev_line = vim.fn.prevnonblank(curr_line - 1)
	local next_line = vim.fn.nextnonblank(curr_line + 1)

	while prev_line > 0 do
		if vim.fn.indent(prev_line) == 0 then
			break
		end
		prev_line = prev_line - 1
	end

	for k, v in ipairs(bullets) do
		-- Check if previous line is part of a list
		if vim.fn.getline(prev_line):sub(1, 1) == v then
			local alternate = math.fmod(k, 2) + 1

			-- If starting a new list, change bullet
			if curr_line - prev_line > 1 then
				-- If between two lists, use a different bullet
				if
					next_line ~= 0
					and vim.fn.getline(next_line):sub(1, 1) == bullets[alternate]
					and next_line - curr_line > 1
				then
					return "+"
				end
				return bullets[alternate]
			end
			return v
		end
	end
	return bullets[1]
end

local function recursive_table(snip, row)
	return sn(
		nil,
		c(1, {
			t(""),
			sn(nil, {
				t({ "", "" }),
				d(1, function()
					local nodes = {}
					for j = 1, tonumber(snip.captures[1]) do
						table.insert(nodes, t("| "))
						table.insert(nodes, i(j, "Item" .. row .. "." .. j))
						table.insert(nodes, t(" "))
					end
					table.insert(nodes, t("|"))
					return sn(nil, nodes)
				end, {}),
				d(2, function()
					return recursive_table(snip, row + 1)
				end, {}),
			}),
		})
	)
end

return {
	s({
		trig = "i",
	}, fmta("*<>*<>", { i(1), i(0) })),
	s({
		trig = "b",
	}, fmta("**<>**<>", { i(1), i(0) })),
	s({
		trig = "bi",
	}, fmta("***<>***<>", { i(1), i(0) })),
	s({
		trig = "(%d)tb",
		regTrig = true,
		hidden = true,
	}, {
		d(1, function(_, snip)
			local nodes = {}
			local captures = tonumber(snip.captures[1])

			for j = 1, captures do
				table.insert(nodes, t("| "))
				table.insert(nodes, i(j, "Column" .. j))
				table.insert(nodes, t(" "))
			end
			table.insert(nodes, t({ "|", "" }))

			for _ = 1, captures do
				table.insert(nodes, t("|"))
				table.insert(nodes, t("----------"))
			end
			table.insert(nodes, t({ "|", "" }))

			for j = captures + 1, 2 * captures do
				table.insert(nodes, t("| "))
				table.insert(nodes, i(j, "Item1." .. j - captures))
				table.insert(nodes, t(" "))
			end
			table.insert(nodes, t("|"))

			return sn(nil, nodes)
		end, {}),
		d(2, function(_, snip)
			return recursive_table(snip, 2)
		end, {}),
	}),
	s({
		trig = "(%d)tbx",
		regTrig = true,
		hidden = true,
	}, {
		d(1, function(_, snip)
			local nodes = {}
			local captures = tonumber(snip.captures[1])

			for j = 1, captures do
				table.insert(nodes, t("| "))
				table.insert(nodes, i(j, "Item1." .. j))
				table.insert(nodes, t(" "))
			end
			table.insert(nodes, t("|"))

			return sn(nil, nodes)
		end, {}),
		d(2, function(_, snip)
			return recursive_table(snip, 2)
		end, {}),
	}),
}, {
	-- Second table: autosnippets
	s({
		trig = ";;(.)",
		wordTrig = false,
		regTrig = true,
		condition = function()
			return is_beginning_of_line(3)
		end,
	}, {
		f(function(_, snip)
			return string.format("%s [%s] ", get_bullet(), snip.captures[1])
		end, {}),
		i(0),
	}),
	s({
		trig = "([-+*]) ;;(.)",
		wordTrig = false,
		regTrig = true,
		condition = function()
			return is_beginning_of_line(5)
		end,
	}, {
		f(function(_, snip)
			return string.format("%s [%s] ", snip.captures[1], snip.captures[2])
		end, {}),
		i(0),
	}),
	s({
		trig = ",,",
		regTrig = false,
		condition = function()
			return is_beginning_of_line(2)
		end,
	}, {
		f(function(_, _)
			return get_bullet() .. " "
		end, {}),
		i(0),
	}),
}
