require("settings")

-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
	vim.fn.system({
		"git", "clone", "--filter=blob:none",
		"https://github.com/folke/lazy.nvim",
		lazypath,
	})
end

vim.opt.rtp:prepend(lazypath)
require("lazy").setup("plugins")

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if not client then return end

    local opts = { buffer = args.buf }
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
    vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)

    -- Restart the server if it exits unexpectedly while buffers still use it
    vim.api.nvim_create_autocmd("LspDetach", {
      buffer = args.buf,
      once = true,
      callback = function(ev)
        local id = ev.data.client_id
        vim.defer_fn(function()
          local c = vim.lsp.get_client_by_id(id)
          if c and not c:is_stopped() then return end
          if vim.api.nvim_buf_is_valid(args.buf) and vim.bo[args.buf].buflisted then
            vim.lsp.enable(client.name, false)
            vim.lsp.enable(client.name, true)
          end
        end, 1000)
      end,
    })

    -- Disable semantic highlighting from LSP
    client.server_capabilities.semanticTokensProvider = nil
  end,
})

--
--
--
-- -- ✅ Only load plugins from the plugins module
-- require("config.mason")
-- require("config.lsp")
