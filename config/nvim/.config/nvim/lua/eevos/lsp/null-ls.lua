-- Configure none-ls, which retains the `null-ls` Lua module for compatibility.
local null_ls_status_ok, null_ls = pcall(require, "null-ls")
if not null_ls_status_ok then
  return
end

local code_actions = null_ls.builtins.code_actions
local completion = null_ls.builtins.completion
local formatting = null_ls.builtins.formatting

local sources = {
  completion.spell,
  code_actions.gitsigns,
  formatting.nginx_beautifier,
  formatting.prettier.with {
    extra_args = {
      "--no-semi",
      "--single-quote",
      "--jsx-single-quote",
    },
  },
  formatting.black.with {
    extra_args = { "--fast" },
  },
  formatting.stylua,
  formatting.shfmt.with {
    extra_args = { "-ci", "-s", "-bn" },
  },
}

-- These sources come from none-ls-extras.
for _, module in ipairs {
  "none-ls.code_actions.eslint",
  "none-ls.diagnostics.eslint",
  "none-ls.diagnostics.flake8",
  "none-ls.diagnostics.shellcheck",
} do
  local available, source = pcall(require, module)
  if available then
    table.insert(sources, source)
  end
end

null_ls.setup {
  debug = false,
  sources = sources,
}
