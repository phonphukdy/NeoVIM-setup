return {
	"nvimtools/none-ls.nvim",
	config = function()
		local null_ls = require("null-ls")

		null_ls.setup({
			sources = {
				null_ls.builtins.formatting.prettier,
				--null_ls.builtins.diagnostics.eslint_d,
				null_ls.builtins.formatting.isort,
				null_ls.builtins.formatting.stylua, -- Lua
				null_ls.builtins.formatting.csharpier, -- C#
				null_ls.builtins.formatting.black, -- Python
			},
			on_attach = function(client, bufnr)
				-- ตรวจสอบว่า client รองรับ formatting ก่อน
				if client.supports_method("textDocument/formatting") then
					vim.api.nvim_buf_set_keymap(
						bufnr,
						"n",
						"<leader>gf",
						"<cmd>lua vim.lsp.buf.format({ async = true })<CR>",
						{ noremap = true, silent = true }
					)
				end
			end,
		})
	end,
}
