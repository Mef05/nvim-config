-- Catppuccin Mocha with mauve as the accent and square (boxy) bars.
-- Matches ~/.config/tmux/tmux.conf.local and the oh-my-zsh "mocha" theme.

require("catppuccin").setup({
	flavour = "mocha",
	background = { light = "latte", dark = "mocha" },
	transparent_background = true,
	integrations = {
		blink_cmp = true,
		fzf = true,
		gitsigns = true,
		harpoon = true,
		indent_blankline = { enabled = true, scope_color = "mauve" },
		mini = { enabled = true },
		neogit = true,
		diffview = true,
		nvimtree = true,
		treesitter = true,
		which_key = true,
		-- Normal mode is mauve (default is blue); visual takes blue so modes stay distinct.
		lualine = {
			all = function(C)
				return {
					normal = { a = { bg = C.mauve, fg = C.crust, gui = "bold" }, b = { fg = C.mauve } },
					visual = { a = { bg = C.blue, fg = C.crust, gui = "bold" }, b = { fg = C.blue } },
				}
			end,
		},
	},
	custom_highlights = function(C)
		local selected = { bg = C.mauve, fg = C.crust }
		return {
			-- Selections match tmux copy mode: dark text on mauve.
			Visual = selected,
			VisualNOS = selected,
			PmenuSel = vim.tbl_extend("force", selected, { bold = true }),
			BlinkCmpMenuSelection = vim.tbl_extend("force", selected, { bold = true }),
			CurSearch = selected,
			IncSearch = selected,
			Search = { bg = C.surface1, fg = C.mauve },

			CursorLineNr = { fg = C.mauve, bold = true },
			MatchParen = { fg = C.mauve, bg = C.surface1, bold = true },

			-- Borders like tmux: quiet separators, mauve on floats.
			WinSeparator = { fg = C.surface0 },
			FloatBorder = { fg = C.mauve },
			FloatTitle = { fg = C.crust, bg = C.mauve, bold = true },
			FzfLuaBorder = { fg = C.mauve },
			FzfLuaTitle = { fg = C.crust, bg = C.mauve, bold = true },
			WhichKeyBorder = { fg = C.mauve },
		}
	end,
})
vim.cmd.colorscheme("catppuccin")

require("lualine").setup({
	options = {
		icons_enabled = true,
		theme = "catppuccin",
		component_separators = "|",
		section_separators = "",
	},
	sections = {
		lualine_c = { { "filename", path = 1 } },
	},
})

local mauve = require("catppuccin.palettes").get_palette("mocha").mauve
require("bufferline").setup({
	options = {
		separator_style = { "", "" },
		indicator = { style = "icon", icon = "▎" },
	},
	highlights = require("catppuccin.special.bufferline").get_theme({
		custom = {
			all = {
				indicator_selected = { fg = mauve },
				indicator_visible = { fg = mauve },
			},
		},
	}),
})
