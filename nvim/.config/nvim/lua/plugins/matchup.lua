return {
	"andymass/vim-matchup",
	dependencies = { "nvim-treesitter/nvim-treesitter" },
	config = function()
		vim.g.matchup_matchparen_offscreen = {}

    vim.cmd("let g:matchup_matchparen_deferred = 1")
    vim.cmd("let g:matchup_matchparen_hi_surround_always = 1")
    vim.cmd("let g:matchup_surround_enabled = 1")

    vim.api.nvim_command("autocmd ColorScheme * highlight MatchWord guifg=none guibg=none gui=underline,italic")

		require("nvim-treesitter").setup()
	end,
}
