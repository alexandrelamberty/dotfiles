-- Plugins, managed by lazy.nvim. Their versions are in lazy-lock.json: :Lazy
-- restore installs those, :Lazy update moves to newer ones and rewrites the file.

-- Install lazy.nvim itself on the first start.
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
	local out = vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"--branch=stable",
		"https://github.com/folke/lazy.nvim.git",
		lazypath,
	})
	if vim.v.shell_error ~= 0 then
		-- Without a network the editor still opens, only without plugins.
		error("could not install lazy.nvim:\n" .. out)
	end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
	-- Libraries ---------------------------------------------------------------
	"nvim-lua/popup.nvim",
	"nvim-lua/plenary.nvim",
	"nvim-neotest/nvim-nio",

	-- Editing niceties --------------------------------------------------------
	"windwp/nvim-autopairs",
	"terrortylor/nvim-comment",
	"folke/which-key.nvim",
	"kevinhwang91/nvim-bqf",
	"folke/zen-mode.nvim",

	-- UI / Theming ------------------------------------------------------------
	-- Only the active colour scheme is loaded, when eevos.theme asks for it.
	{ "marko-cerovac/material.nvim", lazy = true },
	{ "catppuccin/nvim", name = "catppuccin", lazy = true },
	{ "gruvbox-community/gruvbox", lazy = true },
	{ "shaunsingh/nord.nvim", lazy = true },
	{ "olimorris/onedarkpro.nvim", lazy = true },
	{ "lifepillar/vim-solarized8", lazy = true },
	{ "folke/tokyonight.nvim", lazy = true },
	"nvim-tree/nvim-web-devicons",
	"rebelot/heirline.nvim",

	-- Git integrations --------------------------------------------------------
	{ "lewis6991/gitsigns.nvim", version = "2.x" },
	"NeogitOrg/neogit",

	-- Treesitter --------------------------------------------------------------
	-- `main` is the rewrite that supports Neovim 0.12 (the old `master` branch
	-- is frozen and breaks on 0.12). It builds parsers with the `tree-sitter`
	-- CLI (installed through Mason) and has no `nvim-treesitter.configs`.
	{ "nvim-treesitter/nvim-treesitter", branch = "main", build = ":TSUpdate" },
	{ "nvim-treesitter/nvim-treesitter-textobjects", branch = "main" },
	"windwp/nvim-ts-autotag",

	-- Telescope & picker helpers ----------------------------------------------
	{ "nvim-telescope/telescope.nvim", version = "0.2.x" },
	"kishikaisei/telescope-js-package-scripts.nvim",

	-- Completion --------------------------------------------------------------
	"hrsh7th/nvim-cmp",
	"hrsh7th/cmp-nvim-lsp",
	"hrsh7th/cmp-nvim-lua",
	"hrsh7th/cmp-buffer",
	"hrsh7th/cmp-path",
	"hrsh7th/cmp-cmdline",
	"saadparwaiz1/cmp_luasnip",
	"onsails/lspkind.nvim",
	"L3MON4D3/LuaSnip",

	-- LSP / Diagnostics -------------------------------------------------------
	"neovim/nvim-lspconfig",
	"mason-org/mason.nvim",
	"mason-org/mason-lspconfig.nvim",
	"nvimdev/lspsaga.nvim",
	-- Community-maintained continuation of null-ls; it keeps the `null-ls`
	-- Lua API, so the existing language-tooling configuration remains valid.
	"nvimtools/none-ls.nvim",
	"nvimtools/none-ls-extras.nvim",

	-- Debugging ---------------------------------------------------------------
	"mfussenegger/nvim-dap",
	"rcarriga/nvim-dap-ui",

	-- File explorers ----------------------------------------------------------
	{
		"nvim-tree/nvim-tree.lua",
		version = "1.x",
		-- The tree opens folders. The built-in browser must not load before it.
		init = function()
			vim.g.loaded_netrw = 1
			vim.g.loaded_netrwPlugin = 1
		end,
	},
	{
		"kevinhwang91/rnvimr",
		-- The plugin reads these when it loads, before the other settings.
		init = function()
			vim.g.rnvimr_draw_border = 1
			vim.g.rnvimr_enable_picker = 1 -- close Ranger after choosing a file
			vim.g.rnvimr_enable_bw = 1
			-- Ueberzug puts pictures in the wrong place inside this window.
			vim.g.rnvimr_ranger_cmd = { "ranger", "--cmd=set preview_images false" }
		end,
	},
	"akinsho/toggleterm.nvim",

	-- Markdown ----------------------------------------------------------------
	{
		"iamcco/markdown-preview.nvim",
		ft = "markdown",
		build = function()
			require("lazy").load({ plugins = { "markdown-preview.nvim" } })
			vim.fn["mkdp#util#install"]()
		end,
	},
	{
		"MeanderingProgrammer/render-markdown.nvim",
		ft = "markdown",
		dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.nvim" },
		opts = {},
	},

	-- Projects, sessions & start screen ---------------------------------------
	"ahmedkhalf/project.nvim", -- project root detection + history
	"folke/persistence.nvim", -- per-directory session save/restore
	"goolord/alpha-nvim", -- start screen
}, {
	rocks = { enabled = false }, -- no plugin here needs LuaRocks
	ui = { border = "rounded" },
})
