vim.opt.swapfile = false
vim.opt.showtabline = 0
vim.opt.shortmess:append("A")
vim.opt.colorcolumn = "88"

local function set_colorcolumn_highlight()
	vim.api.nvim_set_hl(0, "ColorColumn", { bg = "#25293d" })
end

vim.api.nvim_create_autocmd({ "ColorScheme", "VimEnter" }, {
	callback = set_colorcolumn_highlight,
})
set_colorcolumn_highlight()
