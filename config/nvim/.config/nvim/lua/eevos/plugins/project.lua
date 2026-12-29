-- Project management ----------------------------------------------------------
-- project.nvim detects the project root of the current buffer, `cd`s into it
-- and records every project in a history file. That history feeds both the
-- `:Telescope projects` picker (<leader>P) and the start screen (alpha.lua).

local ok, project = pcall(require, "project_nvim")
if not ok then
  return
end

project.setup({
  -- Pattern-only detection: the "lsp" method relies on LSP APIs that were
  -- removed in recent Neovim releases.
  detection_methods = { "pattern" },
  patterns = {
    ".git",
    "package.json",
    "go.mod",
    "Cargo.toml",
    "pyproject.toml",
    "composer.json",
    "Makefile",
    ".project-root", -- drop this empty file anywhere to mark a project
  },
  exclude_dirs = { "~/.local/*", "~/.cache/*", "/tmp/*" },
  show_hidden = false,
  silent_chdir = true,
  scope_chdir = "global",
})

local tok, telescope = pcall(require, "telescope")
if tok then
  pcall(telescope.load_extension, "projects")
end
