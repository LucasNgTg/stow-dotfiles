local M = {}

-- nodes {{{
local MATH_NODES = {
	displayed_equation = true,
	inline_formula = true,
	math_environment = true,
	-- ERROR = true,
}

local TEXT_NODES = {
	text_mode = true,
	label_definition = true,
	label_reference = true,
}

local CODE_BLOCK_NODES = { -- Add this to define code block node types
	fenced_code_block = true,
	indented_code_block = true, -- Optional: include indented code blocks as well if needed
}
-- }}}

-- check if cursor is in text {{{
function M.in_text(check_parent)
	local node = vim.treesitter.get_node({ ignore_injections = false })

	-- Check for code blocks in any filetype
	local block_node = node
	while block_node do
		if CODE_BLOCK_NODES[block_node:type()] then
			return true -- If in a code block, always consider it text
		end
		block_node = block_node:parent()
	end

	while node do
		if node:type() == "text_mode" then
			if check_parent then
				-- For \text{}
				local parent = node:parent()
				if parent and MATH_NODES[parent:type()] then
					return false
				end
			end
			return true
		elseif MATH_NODES[node:type()] then
			return false
		end
		node = node:parent()
	end
	return true
end
-- }}}

-- get surrounding latex function {{{
function M.get_surrounding_latex_function()
	local ts_utils = require("nvim-treesitter.ts_utils")
	local node = ts_utils.get_node_at_cursor()
	local bufnr = vim.api.nvim_get_current_buf()

	while node do
		local node_text = vim.treesitter.get_node_text(node, bufnr)

		-- Look for LaTeX functions (e.g., \textbf, \emph, etc.)
		if node:type() == "generic_command" then
			return node_text:match("\\([^{}]+)")
		end
		node = node:parent()
	end
end
-- }}}

-- check if cursor is in math zone {{{
function M.is_math(check_mathrm, check_chem)
	local ts_utils = require("nvim-treesitter.ts_utils")
	local node = ts_utils.get_node_at_cursor()
	local current_filetype = vim.bo.filetype
	local tex_fn

	if check_mathrm or check_chem then
		tex_fn = M.get_surrounding_latex_function()
	end

	if current_filetype == "markdown" or current_filetype == "quarto" then
		local block_node = node
		while block_node do
			if CODE_BLOCK_NODES[block_node:type()] then
				return false -- If in a code block in markdown, never consider it math zone
			end
			block_node = block_node:parent()
		end
	end

	while node do
		if TEXT_NODES[node:type()] then
			return false
		end
		if check_mathrm and tex_fn == "mathrm" then
			return false
		end
		if check_chem and tex_fn == "ce" then
			return false
		end
		if MATH_NODES[node:type()] then
			return true
		end
		node = node:parent()
	end
	return false
end
-- }}}


return M
