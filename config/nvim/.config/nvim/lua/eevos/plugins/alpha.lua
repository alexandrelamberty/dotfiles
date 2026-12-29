-- Start screen ----------------------------------------------------------------
-- Shown when Neovim starts without arguments: quick actions plus the most
-- recent projects recorded by project.nvim. Pressing a project's number
-- `cd`s into it and restores its session (or opens a file picker if it has
-- none yet).

local M = {}

local MAX_PROJECTS = 9
local history_file = vim.fn.stdpath("data") .. "/project_nvim/project_history"

-- project.nvim loads its history asynchronously, so read the file directly to
-- have the list ready when the screen is drawn. The file is oldest-first.
local function recent_projects()
  if vim.fn.filereadable(history_file) == 0 then
    return {}
  end
  local seen, projects = {}, {}
  local lines = vim.fn.readfile(history_file)
  for i = #lines, 1, -1 do
    local dir = lines[i]
    if dir ~= "" and not seen[dir] and vim.fn.isdirectory(dir) == 1 then
      seen[dir] = true
      table.insert(projects, dir)
      if #projects >= MAX_PROJECTS then
        break
      end
    end
  end
  return projects
end

local function has_session(dir)
  local ok, persistence = pcall(require, "persistence")
  if not ok then
    return false
  end
  local cwd = vim.fn.getcwd()
  vim.fn.chdir(dir)
  local file = persistence.current()
  vim.fn.chdir(cwd)
  return vim.fn.filereadable(file) == 1
end

function M.open_project(dir)
  vim.cmd("cd " .. vim.fn.fnameescape(dir))
  if has_session(dir) then
    require("persistence").load()
  else
    require("telescope.builtin").find_files({ cwd = dir })
  end
end

local ok, alpha = pcall(require, "alpha")
if not ok then
  return M
end

local dashboard = require("alpha.themes.dashboard")
local button = dashboard.button

dashboard.section.header.val = {
  [[                                                    ]],
  [[ ███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗ ]],
  [[ ████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║ ]],
  [[ ██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║ ]],
  [[ ██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║ ]],
  [[ ██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║ ]],
  [[ ╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝ ]],
}

dashboard.section.buttons.val = {
  button("n", "  New file", "<cmd>enew<cr>"),
  button("f", "  Find file", "<cmd>Telescope find_files<cr>"),
  button("r", "  Recent files", "<cmd>Telescope oldfiles<cr>"),
  button("p", "  Projects", "<cmd>Telescope projects<cr>"),
  button("s", "  Restore session (this dir)", "<cmd>lua require('persistence').load()<cr>"),
  button("l", "  Restore last session", "<cmd>lua require('persistence').load({ last = true })<cr>"),
  button("c", "  Config", "<cmd>cd " .. vim.fn.stdpath("config") .. " | Telescope find_files<cr>"),
  button("q", "  Quit", "<cmd>qa<cr>"),
}

local function projects_section()
  local buttons = {}
  for i, dir in ipairs(recent_projects()) do
    local label = vim.fn.fnamemodify(dir, ":~")
    local rhs = string.format("<cmd>lua require('eevos.plugins.alpha').open_project(%q)<cr>", dir)
    table.insert(buttons, button(tostring(i), "  " .. label, rhs))
  end
  if #buttons == 0 then
    table.insert(buttons, { type = "text", val = "No projects yet", opts = { position = "center", hl = "Comment" } })
  end
  return {
    type = "group",
    val = {
      { type = "text", val = "Recent projects", opts = { position = "center", hl = "Title" } },
      { type = "padding", val = 1 },
      { type = "group", val = buttons, opts = { spacing = 0 } },
    },
  }
end

dashboard.section.footer.val = "cwd: " .. vim.fn.fnamemodify(vim.fn.getcwd(), ":~")
dashboard.section.footer.opts.hl = "Comment"

dashboard.config.layout = {
  { type = "padding", val = 2 },
  dashboard.section.header,
  { type = "padding", val = 2 },
  dashboard.section.buttons,
  { type = "padding", val = 1 },
  projects_section(),
  { type = "padding", val = 1 },
  dashboard.section.footer,
}

alpha.setup(dashboard.config)

-- :Dashboard reopens the start screen at any time.
vim.api.nvim_create_user_command("Dashboard", function()
  require("alpha").start(false)
end, {})

return M
