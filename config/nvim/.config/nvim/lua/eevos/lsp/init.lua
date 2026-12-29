if type(vim.lsp.config) ~= "table" or type(vim.lsp.enable) ~= "function" then
  return
end

local handlers = require("eevos.lsp.handlers")
handlers.setup()

pcall(function()
  require("mason").setup()
  require("mason-lspconfig").setup({
    ensure_installed = {
      "bashls", "clangd", "cssls", "dockerls", "gopls", "graphql", "html",
      "intelephense", "jsonls", "lua_ls", "ltex", "pyright", "tailwindcss",
      "texlab", "ts_ls", "vimls", "yamlls",
    },
    automatic_enable = false,
  })
end)

local servers = {
  bashls = "bashls",
  clangd = "clangd",
  cssls = "cssls",
  dockerls = "dockerls",
  gopls = "gopls",
  graphql = "graphql",
  html = "html",
  intelephense = "php-ls",
  jsonls = "jsonls",
  lua_ls = "sumneko_lua",
  ltex = "ltex",
  pyright = "pyright",
  tailwindcss = "tailwindcss",
  texlab = "latex-ls",
  ts_ls = "tsserver",
  vimls = "vim-ls",
  yamlls = "yaml-ls",
}

for server, module in pairs(servers) do
  local config = { capabilities = handlers.capabilities, on_attach = handlers.on_attach }
  local loaded, server_settings = pcall(require, "eevos.lsp.settings." .. module)
  if loaded and type(server_settings) == "table" then
    config = vim.tbl_deep_extend("force", config, server_settings)
  end
  vim.lsp.config(server, config)
end

vim.lsp.enable(vim.tbl_keys(servers))
require("eevos.lsp.null-ls")

return handlers
