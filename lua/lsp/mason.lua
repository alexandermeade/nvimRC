-- Initialize Mason
require("mason").setup()

-- Connect Mason to LSPConfig
require("mason-lspconfig").setup({
    ensure_installed = { "clangd", "pyright", "tsserver" },
})

-- Setup LSP servers
local lspconfig = require("lspconfig")
local capabilities = require("cmp_nvim_lsp").default_capabilities()

lspconfig.clangd.setup({ capabilities = capabilities })
lspconfig.pyright.setup({ capabilities = capabilities })
lspconfig.tsserver.setup({ capabilities = capabilities })

