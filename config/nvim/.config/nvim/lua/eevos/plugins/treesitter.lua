-- Treesitter (nvim-treesitter `main` branch, Neovim 0.12+) --------------------
-- The `main` rewrite only installs parsers and queries. Highlighting and
-- indentation are switched on per buffer below with Neovim's own API.

local ok, ts = pcall(require, "nvim-treesitter")
if not ok then
  return
end

ts.setup({})

local parsers = {
  "bash", "c", "cpp", "css", "dockerfile", "go", "html", "javascript",
  "json", "lua", "markdown", "markdown_inline", "php", "query", "rust", "tsx",
  "typescript", "vim", "vimdoc", "yaml",
}

-- Filetypes that keep Vim's regular indent instead of treesitter's.
local no_ts_indent = { yaml = true, python = true, html = true, javascript = true }

-- Install missing parsers once Mason has put `tree-sitter` on PATH
-- (Mason is set up later, in eevos.lsp).
vim.api.nvim_create_autocmd("VimEnter", {
  once = true,
  callback = function()
    local installed = {}
    for _, lang in ipairs(ts.get_installed()) do
      installed[lang] = true
    end
    local missing = vim.tbl_filter(function(lang)
      return not installed[lang]
    end, parsers)
    if #missing == 0 then
      return
    end
    if vim.fn.executable("tree-sitter") == 0 then
      vim.notify(
        "[treesitter] `tree-sitter` CLI not found; run :MasonInstall tree-sitter-cli",
        vim.log.levels.WARN
      )
      return
    end
    ts.install(missing)
  end,
})

local TS_INDENT = "v:lua.require'nvim-treesitter'.indentexpr()"

local function attach(buf, ft)
  local lang = vim.treesitter.language.get_lang(ft)
  if not lang or not pcall(vim.treesitter.start, buf, lang) then
    return
  end
  if not no_ts_indent[ft] then
    vim.bo[buf].indentexpr = TS_INDENT
  end
end

local group = vim.api.nvim_create_augroup("eevos_treesitter", { clear = true })

vim.api.nvim_create_autocmd("FileType", {
  group = group,
  callback = function(args)
    -- Deferred so Vim's own indent/<ft>.vim (which runs after this autocmd)
    -- doesn't overwrite the treesitter indentexpr.
    vim.schedule(function()
      if vim.api.nvim_buf_is_valid(args.buf) then
        attach(args.buf, vim.bo[args.buf].filetype)
      end
    end)
  end,
})

-- Files given on the command line get their indent script re-run during
-- startup, so attach those again once startup is done.
vim.api.nvim_create_autocmd("VimEnter", {
  group = group,
  once = true,
  callback = function()
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
      if vim.api.nvim_buf_is_loaded(buf) and vim.bo[buf].filetype ~= "" then
        attach(buf, vim.bo[buf].filetype)
      end
    end
  end,
})

-- Auto close/rename HTML & JSX tags.
local aok, autotag = pcall(require, "nvim-ts-autotag")
if aok then
  autotag.setup()
end

-- Text objects ----------------------------------------------------------------
local tok, textobjects = pcall(require, "nvim-treesitter-textobjects")
if not tok then
  return
end

textobjects.setup({
  select = {
    lookahead = true, -- jump forward to the next text object, like targets.vim
    selection_modes = {
      ["@parameter.outer"] = "v", -- charwise
      ["@function.outer"] = "V", -- linewise
      ["@class.outer"] = "<c-v>", -- blockwise
    },
    include_surrounding_whitespace = true,
  },
})

local select = require("nvim-treesitter-textobjects.select")
for lhs, spec in pairs({
  af = { "@function.outer", "textobjects", "Around function" },
  ["if"] = { "@function.inner", "textobjects", "Inside function" },
  ac = { "@class.outer", "textobjects", "Around class" },
  ic = { "@class.inner", "textobjects", "Inside class" },
  as = { "@local.scope", "locals", "Language scope" },
}) do
  vim.keymap.set({ "x", "o" }, lhs, function()
    select.select_textobject(spec[1], spec[2])
  end, { desc = spec[3] })
end
