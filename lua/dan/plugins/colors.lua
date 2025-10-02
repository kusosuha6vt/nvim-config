return {
	"rose-pine/neovim",
	lazy = false,
	priority=1000,
	name = "rose-pine",
	config = function()
		vim.opt.termguicolors = true
		vim.cmd("colorscheme rose-pine")
	end
}

