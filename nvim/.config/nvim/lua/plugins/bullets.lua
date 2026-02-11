return {
	"bullets-vim/bullets.vim",
  ft = { "markdown", "text", "gitcommit", "scratch" },
	config = function()
		vim.cmd("let g:bullets_enabled_file_types = [ 'markdown', 'text', 'gitcommit', 'scratch' ]")
		vim.cmd("let g:bullets_enable_in_empty_buffers = 0")
		vim.cmd("let g:bullets_outline_levels = ['ROM', 'ABC', 'num', 'abc', 'rom', 'std+', 'std*', 'std-']")
	end,
}
