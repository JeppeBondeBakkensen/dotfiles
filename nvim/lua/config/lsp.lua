local function disable_inlay_hints(args)
	if vim.lsp.inlay_hint then
		pcall(vim.lsp.inlay_hint.enable, false, { bufnr = args.buf })
	end
end

vim.api.nvim_create_autocmd({ "LspAttach", "BufEnter", "WinEnter", "TextChanged", "TextChangedI" }, {
	callback = disable_inlay_hints,
})
