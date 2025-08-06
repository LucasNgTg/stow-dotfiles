return {
	"kylechui/nvim-surround",
	version = "*", -- Use for stability; omit to use `main` branch for the latest features
	event = "VeryLazy",
	config = function()
		local surr_utils = require("nvim-surround.config")

    local tex_aliases = {
      x = "xcancel",
      ["-"] = "cancel",
      box = "Aboxed",
      tt = "text"
    }

		local env_aliases = {
			ali = "aligned",
			gat = "gathered",
			arr = "array",
			cas = "cases",
			rca = "rcases",
			mat = "matrix",
			bma = "bmatrix",
			vma = "vmatrix",
		}

		require("nvim-surround").setup({
			surrounds = {
				["l"] = {
					add = function()
						local clipboard = vim.fn.getreg("+"):gsub("\n", "")
						return {
							{ "[" },
							{ "](" .. clipboard .. ")" },
						}
					end,
					find = "%b[]%b()",
					delete = "^(%[)().-(%]%b())()$",
					change = {
						target = "^()()%b[]%((.-)()%)$",
						replacement = function()
							local clipboard = vim.fn.getreg("+"):gsub("\n", "")
							return {
								{ "" },
								{ clipboard },
							}
						end,
					},
				},
				["x"] = {
					add = function()
						local input = surr_utils.get_input("Enter LaTeX method: ")
            local tex_fn

						if input then
							if tex_aliases[input] then
                tex_fn = tex_aliases[input]
              else
                tex_fn = input
							end

							return {
								{ "\\" .. tex_fn .. "{" },
								{ "}" },
							}
						end
					end,
					find = [=[\[^\{}%[%]]-%b{}]=],
					delete = [[^(\[^\{}]-{)().-(})()$]],
					change = {
						target = [[^\([^\{}]-)()%b{}()()$]],
						replacement = function()
							local input = surr_utils.get_input("Enter LaTeX method: ")
              local tex_fn

							if input then
                if tex_aliases[input] then
                  tex_fn = tex_aliases[input]
                else
                  tex_fn = input
                end
								return { { tex_fn }, { "" } }
							end
						end,
					},
				},
				["X"] = {
					add = function()
						local input = surr_utils.get_input("Environment: ")
						local env

						if input then
							if env_aliases[input] then
								env = env_aliases[input]
							else
								env = input
							end
							return { { "\\begin{" .. env .. "}" }, { "\\end{" .. env .. "}" } }
						end
					end,
					find = [[\begin%b{}.-\end%b{}]],
					delete = [[^(\begin%b{}%s)().*(%s\end%b{})()$]],
					change = {
						target = [[\begin{(.-)()%}.*\end{(.-)()}$]],
						replacement = function()
							local input = require("nvim-surround.config").get_input("Environment: ")
							local env

							if input then
								if env_aliases[input] then
									env = env_aliases[input]
								else
									env = input
								end
								return { { env }, { env } }
							end
						end,
					},
				},
				["I"] = {
					add = function()
						local input = surr_utils.get_input("Enter delimiters: ")
						if input then
							return {
								{ input },
								{ input },
							}
						end
					end,
				},
				["t"] = {
					-- add = wrap_with_abbreviation,
					add = function()
						local input = vim.fn.input("HTML tag: ")

						if input then
							--- hat_tip to https://github.com/b0o/nvim-conf/blob/363e126f6ae3dff5f190680841e790467a00124d/lua/user/util/wrap.lua#L12
							local bufnr = 0
							local client =
								unpack(vim.lsp.get_clients({ bufnr = bufnr, name = "emmet_language_server" }))
							if client then
								local splitter = "BENNYSPECIALSECRETSTRING"
								local response = client.request_sync("emmet/expandAbbreviation", {
									abbreviation = input,
									language = vim.opt.filetype,
									options = {
										text = splitter,
									},
								}, 50, bufnr)
								if response then
									if response.err then
										vim.notify(response.err.message)
									else
										return (vim.split(response.result, splitter))
									end
								end
							end
						end
					end,
					find = function()
						return surr_utils.get_selection({ motion = "at" })
					end,
					delete = "^(%b<>)().-(%b<>)()$",
					change = {
						-- TODO: this is cribbed from the original impl
						-- but doesn't yet actually call emmet
						target = "^<([^%s<>]*)().-([^/]*)()>$",
						replacement = function()
							local input = vim.fn.input("New HTML tag: ")
							if input then
								local element = input:match("^<?([^%s>]*)")
								local attributes = input:match("^<?[^%s>]*%s+(.-)>?$")

								local open = attributes and element .. " " .. attributes or element
								local close = element

								return { { open }, { close } }
							end
						end,
					},
				},
			},
		})
	end,
}
