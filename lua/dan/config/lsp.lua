local lsp = require("lsp-zero").preset({})

-- Keymaps when an LSP attaches
lsp.on_attach(function(client, bufnr)
  lsp.default_keymaps({ buffer = bufnr })

  local opts = { buffer = bufnr, remap = false }
  local bind = vim.keymap.set

  -- Example LSP shortcuts
  bind("n", "gd", vim.lsp.buf.definition, opts)
  bind("n", "K", vim.lsp.buf.hover, opts)
  bind("n", "<leader>rn", vim.lsp.buf.rename, opts)
  bind("n", "<leader>ca", vim.lsp.buf.code_action, opts)
  bind("n", "gr", vim.lsp.buf.references, opts)
end)

-- Ensure some servers are installed
require("mason-lspconfig").setup({
  ensure_installed = {
    "lua_ls",  -- for Lua
    "clangd",  -- for C/C++
  },
})

-- Optional: configure specific servers
local lspconfig = require("lspconfig")

lspconfig.lua_ls.setup(lsp.nvim_lua_ls()) -- recommended Lua config
lspconfig.clangd.setup({}) -- defaults are usually fine

lsp.setup()

