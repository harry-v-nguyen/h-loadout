return {
	"nvim-treesitter/nvim-treesitter",
	-- Termux packages Neovim with prebuilt parsers.
	cond = vim.fn.has("android") == 0,
	build = ":TSUpdate",
	opts = {
		highlight = { enable = true },
		indent = { enable = true },
		autotag = { enable = true },
		ensure_installed = {
			"lua",
			"vim",
			"vimdoc",
			"query",
			"markdown",
			"markdown_inline",
			"go",
			"gomod",
			"gosum",
			"gowork",
			"templ",
		},
		auto_install = false,
	},
}
