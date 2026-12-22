-- Let Neovim use its built-in Termux clipboard provider on Android.
if vim.fn.has("android") == 0 or vim.fn.executable("termux-clipboard-set") == 0 then
	require("config.remote_clipboard").setup()
end
vim.opt.number = true
vim.opt.cursorline = true
-- vim.opt.relativenumber = true
vim.opt.shiftwidth = 4
vim.opt.scrolloff = 10
vim.opt.sidescrolloff = 10
