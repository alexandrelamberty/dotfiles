local M = {}

function M.setup()
  local S = vim.diagnostic.severity
  vim.diagnostic.config({
    virtual_text = false, update_in_insert = true,
    underline = true, severity_sort = true,
    signs = {
      text = { [S.ERROR] = "", [S.WARN] = "", [S.HINT] = "", [S.INFO] = "" },
    },
    float = { focusable = false, style = "minimal", border = "rounded", source = true, header = "", prefix = "" },
  })
end

local function highlight_document(client, bufnr)
  if not client.server_capabilities.documentHighlightProvider then return end
  local group = vim.api.nvim_create_augroup("lsp_document_highlight", { clear = false })
  vim.api.nvim_clear_autocmds({ group = group, buffer = bufnr })
  vim.api.nvim_create_autocmd("CursorHold", { group = group, buffer = bufnr, callback = vim.lsp.buf.document_highlight })
  vim.api.nvim_create_autocmd("CursorMoved", { group = group, buffer = bufnr, callback = vim.lsp.buf.clear_references })
end

function M.format(opts)
  vim.lsp.buf.format(vim.tbl_extend("force", {
    async = false,
    timeout_ms = 1000,
    filter = function(client) return client.name == "null-ls" or client.name == "none-ls" end,
  }, opts or {}))
end

function M.on_attach(client, bufnr)
  if client.name == "tsserver" or client.name == "ts_ls" then
    client.server_capabilities.documentFormattingProvider = false
    client.server_capabilities.documentRangeFormattingProvider = false
  end
  local mappings = {
    { "gD", vim.lsp.buf.declaration, "LSP declaration" },
    { "gd", vim.lsp.buf.definition, "LSP definition" },
    { "gi", vim.lsp.buf.implementation, "LSP implementation" },
    { "gr", vim.lsp.buf.references, "LSP references" },
    { "K", function() vim.lsp.buf.hover({ border = "rounded" }) end, "LSP hover" },
    { "<C-k>", function() vim.lsp.buf.signature_help({ border = "rounded" }) end, "LSP signature help" },
    { "gl", vim.diagnostic.open_float, "Line diagnostics" },
    { "[d", function() vim.diagnostic.jump({ count = -1, float = true }) end, "Previous diagnostic" },
    { "]d", function() vim.diagnostic.jump({ count = 1, float = true }) end, "Next diagnostic" },
    { "<leader>lq", vim.diagnostic.setloclist, "Diagnostics quickfix" },
  }
  for _, mapping in ipairs(mappings) do
    vim.keymap.set("n", mapping[1], mapping[2], { buffer = bufnr, silent = true, desc = mapping[3] })
  end
  if vim.api.nvim_buf_get_commands(bufnr, { builtin = false }).Format == nil then
    vim.api.nvim_buf_create_user_command(bufnr, "Format", M.format, { desc = "Format the current buffer" })
  end
  highlight_document(client, bufnr)
end

local status_ok, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
if status_ok then M.capabilities = cmp_nvim_lsp.default_capabilities() end
return M
