return {
  cmd = { "emmet-ls", "--stdio" },
  filetypes = { "html", "css", "scss", "javascriptreact", "typescriptreact" },
  root_dir = function() return vim.uv.cwd() end,
  settings = {},
}
