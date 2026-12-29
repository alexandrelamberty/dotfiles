local status_ok, which_key = pcall(require, "which-key")
if not status_ok then
  return
end

local setup = {
  plugins = {
    marks = true,      -- shows a list of your marks on ' and `
    registers = true,  -- shows your registers on " in NORMAL or <C-r> in INSERT mode
    spelling = {
      enabled = true,  -- enabling this will show WhichKey when pressing z= to select spelling suggestions
      suggestions = 20 -- how many suggestions should be shown in the list?
    },
    -- the presets plugin, adds help for a bunch of default keybindings in Neovim
    -- No actual key bindings are created
    presets = {
      operators = false,    -- adds help for operators like d, y, ... and registers them for motion / text object completion
      motions = false,      -- adds help for motions
      text_objects = false, -- help for text objects triggered after entering an operator
      windows = true,       -- default bindings on <c-w>
      nav = true,           -- misc bindings to work with windows
      z = true,             -- bindings for folds, spelling and others prefixed with z
      g = true              -- bindings for prefixed with g
    }
  },
  icons = {
    breadcrumb = "»", -- symbol used in the command line area that shows your active key combo
    separator = "", -- symbol used between a key and it's label
    group = ""      -- symbol prepended to a group
  },
  layout = {
    height = {
      min = 4,
      max = 25
    }, -- min and max height of the columns
    width = {
      min = 20,
      max = 50
    },                   -- min and max width of the columns
    spacing = 3,         -- spacing between columns
    align = "left"       -- align columns left, center or right
  },
  show_help = true,  -- show help message on the command line when the popup is visible
}

which_key.setup(setup)

local opts = {
  mode = "n",     -- NORMAL mode
  prefix = "<leader>",
  buffer = nil,   -- Global mappings. Specify a buffer number for buffer local mappings
  silent = true,  -- use `silent` when creating keymaps
  noremap = true, -- use `noremap` when creating keymaps
  nowait = true   -- use `nowait` when creating keymaps
}

local mappings = {
  ["b"] = {
    "<cmd>lua require('telescope.builtin').buffers(require('telescope.themes').get_dropdown{previewer = false})<cr>",
    "Buffers"
  },
  ["e"] = {
    "<cmd>NvimTreeToggle<cr>",
    "Explorer"
  },
  ["w"] = {
    "<cmd>w!<CR>",
    "Save"
  },
  ["q"] = {
    "<cmd>Telescope lsp_document_symbols<cr>",
    "Document Symbols"
  },
  ["c"] = {
    "<cmd>bd!<CR>",
    "Close Buffer"
  },
  ["h"] = {
    "<cmd>split<cr>",
    "Split below"
  },
  ["H"] = {
    "<cmd>nohlsearch<CR>",
    "No Highlight"
  },
  ["F"] = {
    "<cmd>lua require('telescope.builtin').find_files()<cr>",
    "Find files"
  },
  ["T"] = {
    "<cmd>Telescope live_grep theme=ivy<cr>",
    "Find Text"
  },
  ["P"] = {
    "<cmd>Telescope projects<cr>",
    "Projects"
  },
  ["D"] = {
    "<cmd>Dashboard<cr>",
    "Dashboard"
  },
  S = {
    name = "Session",
    s = { "<cmd>lua require('persistence').load()<cr>", "Restore (this dir)" },
    l = { "<cmd>lua require('persistence').load({ last = true })<cr>", "Restore last" },
    f = { "<cmd>lua require('persistence').select()<cr>", "Pick session" },
    d = { "<cmd>lua require('persistence').stop()<cr>", "Don't save on exit" },
  },
  ["v"] = {
    "<cmd>vsplit<cr>",
    "Split right"
  },
  p = {
    name = "Plugins",
    i = {
      "<cmd>Lazy install<cr>",
      "Install"
    },
    s = {
      "<cmd>Lazy sync<cr>",
      "Sync"
    },
    S = {
      "<cmd>Lazy<cr>",
      "Status"
    },
    u = {
      "<cmd>Lazy update<cr>",
      "Update"
    }
  },
  f = {
    name = "Files and folds",
    f = {
      "<cmd>Telescope find_files<cr>",
      "Find file"
    },
    n = {
      "<cmd>enew<cr>",
      "New file"
    },
    O = {
      "<cmd>set foldlevel=20<cr>",
      "Open All"
    },
    C = {
      "<cmd>set foldlevel=0<cr>",
      "Close All"
    },
    c = {
      "<cmd>foldclose<cr>",
      "Close"
    },
    o = {
      "<cmd>foldopen<cr>",
      "Open"
    }
  },
  g = {
    name = "Git",
    g = {
      "<cmd>lua _LAZYGIT_TOGGLE()<CR>",
      "Lazygit"
    },
    j = {
      "<cmd>lua require 'gitsigns'.next_hunk()<cr>",
      "Next Hunk"
    },
    k = {
      "<cmd>lua require 'gitsigns'.prev_hunk()<cr>",
      "Prev Hunk"
    },
    l = {
      "<cmd>lua require 'gitsigns'.blame_line()<cr>",
      "Blame"
    },
    p = {
      "<cmd>lua require 'gitsigns'.preview_hunk()<cr>",
      "Preview Hunk"
    },
    r = {
      "<cmd>lua require 'gitsigns'.reset_hunk()<cr>",
      "Reset Hunk"
    },
    R = {
      "<cmd>lua require 'gitsigns'.reset_buffer()<cr>",
      "Reset Buffer"
    },
    s = {
      "<cmd>lua require 'gitsigns'.stage_hunk()<cr>",
      "Stage Hunk"
    },
    u = {
      "<cmd>lua require 'gitsigns'.undo_stage_hunk()<cr>",
      "Undo Stage Hunk"
    },
    o = {
      "<cmd>Telescope git_status<cr>",
      "Open changed file"
    },
    b = {
      "<cmd>Telescope git_branches<cr>",
      "Checkout branch"
    },
    c = {
      "<cmd>Telescope git_commits<cr>",
      "Checkout commit"
    },
    d = {
      "<cmd>Gitsigns diffthis HEAD<cr>",
      "Diff"
    }
  },
  d = {
    name = "DAP",
    z = {
      "<cmd>lua require'dapui'.toggle()<cr>",
      "UI"
    },
    a = {
      "<cmd>lua require'dap'.continue()<cr>",
      "Continue"
    },
    o = {
      "<cmd>lua require'dap'.step_over()<cr>",
      "Step Over"
    },
    i = {
      "<cmd>lua require'dap'.step_into()<cr>",
      "Step Into"
    },
    t = {
      "<cmd>lua require'dap'.step_out()<cr>",
      "Step Out"
    },
    b = {
      "<cmd>lua require'dap'.toggle_breakpoint()<cr>",
      "Toggle Breakpoint"
    },
    w = {
      "<cmd>lua require'dap.ui.widgets'.hover()<cr>",
      "Widget Hover"
    },
    u = {
      "<cmd>lua local widgets=require'dap.ui.widgets';widgets.centered_float(widgets.scopes)<cr>",
      "Scopes"
    },
    I = {
      "<cmd>lua require'dap'.set_breakpoint(vim.fn.input('Breakpoint condition: '))<cr>",
      "Breakpoint condition"
    },
    j = {
      "<cmd>lua require'dap'.set_breakpoint(nil, nil, vim.fn.input('Log point message: '))<CR>",
      "Log point message"
    },
    l = {
      "<cmd>lua require'dap'.repl.open()<cr>",
      "Repl Open"
    },
    q = {
      "<cmd>lua require'dap'.run_last()<cr>",
      "Run Last"
    }
  },
  l = {
    name = "LSP",
    a = {
      "<cmd>lua vim.lsp.buf.code_action()<cr>",
      "Code Action"
    },
    d = {
      "<cmd>Telescope diagnostics bufnr=0<cr>",
      "Document Diagnostics"
    },
    w = {
      "<cmd>Telescope diagnostics<cr>",
      "Workspace Diagnostics"
    },
    f = {
      "<cmd>lua require('eevos.lsp.handlers').format()<cr>",
      "Format"
    },
    i = {
      "<cmd>checkhealth vim.lsp<cr>",
      "Info"
    },
    I = {
      "<cmd>Mason<cr>",
      "Installer Info"
    },
    j = {
      "<cmd>lua vim.diagnostic.jump({ count = 1, float = true })<CR>",
      "Next Diagnostic"
    },
    k = {
      "<cmd>lua vim.diagnostic.jump({ count = -1, float = true })<cr>",
      "Prev Diagnostic"
    },
    l = {
      "<cmd>lua vim.lsp.codelens.run()<cr>",
      "CodeLens Action"
    },
    q = {
      "<cmd>lua vim.diagnostic.setloclist()<cr>",
      "Quickfix"
    },
    r = {
      "<cmd>lua vim.lsp.buf.rename()<cr>",
      "Rename"
    },
    s = {
      "<cmd>Telescope lsp_document_symbols<cr>",
      "Document Symbols"
    },
    S = {
      "<cmd>Telescope lsp_dynamic_workspace_symbols<cr>",
      "Workspace Symbols"
    }
  },
  s = {
    name = "Search",
    b = {
      "<cmd>Telescope git_branches<cr>",
      "Checkout branch"
    },
    c = {
      "<cmd>Telescope colorscheme<cr>",
      "Colorscheme"
    },
    h = {
      "<cmd>Telescope help_tags<cr>",
      "Find Help"
    },
    M = {
      "<cmd>Telescope man_pages<cr>",
      "Man Pages"
    },
    r = {
      "<cmd>Telescope oldfiles<cr>",
      "Open Recent File"
    },
    R = {
      "<cmd>Telescope registers<cr>",
      "Registers"
    },
    k = {
      "<cmd>Telescope keymaps<cr>",
      "Keymaps"
    },
    C = {
      "<cmd>Telescope commands<cr>",
      "Commands"
    }
  },

  t = {
    name = "Terminal",
    n = {
      "<cmd>lua _NODE_TOGGLE()<cr>",
      "Node"
    },
    u = {
      "<cmd>lua _NCDU_TOGGLE()<cr>",
      "NCDU"
    },
    t = {
      "<cmd>lua _HTOP_TOGGLE()<cr>",
      "Htop"
    },
    p = {
      "<cmd>lua _PYTHON_TOGGLE()<cr>",
      "Python"
    },
    f = {
      "<cmd>ToggleTerm direction=float<cr>",
      "Float"
    },
    h = {
      "<cmd>ToggleTerm size=10 direction=horizontal<cr>",
      "Horizontal"
    }
  }
}


-- Convert the remaining older mapping table to which-key's current
-- specification before registering it.  Passing it to `register` (or using
-- `{ version = 1 }`) keeps the legacy-spec warning alive on every VimEnter.
local spec = {}

local function add_mappings(entries, prefix)
  for key, value in pairs(entries) do
    if key == "name" then
      table.insert(spec, vim.tbl_extend("force", { prefix, group = value }, opts))
    elseif type(value) == "table" then
      if type(value[1]) == "string" then
        table.insert(spec, vim.tbl_extend("force", {
          prefix .. key,
          value[1],
          desc = value[2],
        }, opts))
      else
        add_mappings(value, prefix .. key)
      end
    end
  end
end

add_mappings(mappings, opts.prefix)
which_key.add(spec)
which_key.add({ "<leader>w", "<cmd>w<cr>", desc = "Save", mode = "x" })
