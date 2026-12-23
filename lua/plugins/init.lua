vim.pack.add({
	"https://www.github.com/lewis6991/gitsigns.nvim",
	"https://www.github.com/echasnovski/mini.nvim",
	"https://www.github.com/ibhagwan/fzf-lua",
	"https://www.github.com/nvim-tree/nvim-tree.lua",
	{
		src = "https://github.com/nvim-treesitter/nvim-treesitter",
		branch = "main",
		build = ":TSUpdate",
	},
	-- Language Server Protocols
	"https://www.github.com/neovim/nvim-lspconfig",
	"https://github.com/mason-org/mason.nvim",
	"https://github.com/williamboman/mason-lspconfig.nvim",
	"https://github.com/creativenull/efmls-configs-nvim",
	{
		src = "https://github.com/saghen/blink.cmp",
		version = vim.version.range("1.*"),
	},
	"https://github.com/mrcjkb/haskell-tools.nvim",
	{
		src = "https://github.com/mrcjkb/rustaceanvim",
		version = vim.version.range("^5"),
		lazy = false,
	},
	"https://github.com/mfussenegger/nvim-jdtls",
	"https://github.com/mfussenegger/nvim-dap",
	"https://github.com/jay-babu/mason-nvim-dap.nvim",
	"https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",
	"https://github.com/L3MON4D3/LuaSnip",

	-- New Plugins
	"https://github.com/nvim-lua/plenary.nvim",
	{ name = "catppuccin", src = "https://github.com/catppuccin/nvim" },
	"https://github.com/nvim-lualine/lualine.nvim",
	"https://github.com/akinsho/bufferline.nvim",
	"https://github.com/folke/which-key.nvim",
	"https://github.com/stevearc/dressing.nvim",
	"https://github.com/lukas-reineke/indent-blankline.nvim",
	"https://github.com/ThePrimeagen/harpoon",
	"https://github.com/NeogitOrg/neogit",
	"https://github.com/sindrets/diffview.nvim",
	"https://github.com/nvim-tree/nvim-web-devicons",
	"https://github.com/MeanderingProgrammer/render-markdown.nvim",
})

local function packadd(name)
	vim.cmd("packadd " .. name)
end
packadd("nvim-treesitter")
packadd("gitsigns.nvim")
packadd("mini.nvim")
packadd("fzf-lua")
packadd("nvim-tree.lua")
-- LSP
packadd("nvim-lspconfig")
packadd("mason.nvim")
packadd("mason-lspconfig.nvim")
packadd("efmls-configs-nvim")
packadd("blink.cmp")
packadd("haskell-tools.nvim")
packadd("rustaceanvim")
packadd("nvim-jdtls")
packadd("nvim-dap")
packadd("mason-nvim-dap.nvim")
packadd("mason-tool-installer.nvim")
packadd("LuaSnip")

-- New Plugins Load
packadd("plenary.nvim")
packadd("catppuccin")
packadd("lualine.nvim")
packadd("bufferline.nvim")
packadd("which-key.nvim")
packadd("dressing.nvim")
packadd("indent-blankline.nvim")
packadd("harpoon")
packadd("neogit")
packadd("diffview.nvim")
packadd("nvim-web-devicons")
packadd("render-markdown.nvim")
