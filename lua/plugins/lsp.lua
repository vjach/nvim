return {
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = {
			"mason-org/mason.nvim",
			"neovim/nvim-lspconfig",
			"saghen/blink.cmp",
		},
		config = function()
			vim.diagnostic.config({
				virtual_text = true,
				signs = true,
				underline = true,
				severity_sort = true,
			})

			vim.lsp.config("*", {
				capabilities = require("blink.cmp").get_lsp_capabilities(),
			})

			vim.lsp.config("pyright", {
				settings = {
					python = {
						analysis = {
							typeCheckingMode = "basic",
						},
					},
				},
			})

			vim.lsp.config("clangd", {
				cmd = {
					"clangd",
					"--background-index",
					"--compile-commands-dir=build",
					"--query-driver=/usr/bin/c++,/usr/bin/g++*,/usr/bin/gcc*",
					"--clang-tidy",
					"--completion-style=detailed",
					"--header-insertion=iwyu",
				},
			})

			vim.lsp.config("cmake", {
				init_options = {
					buildDirectory = "build",
				},
			})

			require("mason-lspconfig").setup({
				ensure_installed = {
					"pyright",
					"clangd",
					"cmake",
				},
			})
		end,
	},
}
