-- Sessions --------------------------------------------------------------------
-- persistence.nvim saves the open buffers/windows per working directory when
-- Neovim exits, so reopening a project brings back where you left off.

local ok, persistence = pcall(require, "persistence")
if not ok then
  return
end

vim.opt.sessionoptions = { "buffers", "curdir", "tabpages", "winsize", "help", "globals", "folds" }

persistence.setup({
  dir = vim.fn.stdpath("state") .. "/sessions/",
  need = 1, -- only save when at least one file buffer is open
})

-- Don't save a session for the start screen alone.
vim.api.nvim_create_autocmd("User", {
  pattern = "PersistenceSavePre",
  callback = function()
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
      if vim.bo[buf].filetype == "alpha" then
        pcall(vim.api.nvim_buf_delete, buf, { force = true })
      end
    end
  end,
})
