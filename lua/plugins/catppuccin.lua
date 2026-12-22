return {
	"catppuccin/nvim",
	name = "catppuccin",
	priority = 1000,
	config = function()
		require("catppuccin").setup({
			flavour = "mocha",
			background = { light = "latte", dark = "mocha" },
			transparent_background = true,

			color_overrides = {
				mocha = {
					-- Backgrounds
					base = "#080F24",
					mantle = "#080F24",
					crust = "#080F24",

					-- Surfaces
					surface0 = "#132338",
					surface1 = "#132338",
					surface2 = "#193653",

					-- Overlays / inactive
					overlay0 = "#193653",
					overlay1 = "#526B85",
					overlay2 = "#9CB4CB",

					-- Text
					text = "#C5D9ED",
					subtext1 = "#E5F0FA",
					subtext0 = "#9CB4CB",

					-- Palette
					blue = "#38A5F5",
					sapphire = "#40D9E6",
					sky = "#87E7EF",
					teal = "#56E6B5",
					green = "#56E6B5",
					yellow = "#F2C66D",
					peach = "#FFDA95",
					red = "#F07189",
					maroon = "#FFA0AE",
					mauve = "#B49AF5",
					pink = "#CDBAF9",
					flamingo = "#FFDA95",
					rosewater = "#E5F0FA",
					lavender = "#80C5FA",
				},
			},

			custom_highlights = function(c)
				return {
					CursorLine = { bg = "#132338" },   -- deep
					CursorLineNr = { fg = c.sapphire, bold = true }, -- cyan, active line

					-- Relative line numbers: dim (#9CB4CB = inactive text role)
					LineNr = { fg = "#9CB4CB" },
					LineNrAbove = { fg = "#9CB4CB" },
					LineNrBelow = { fg = "#9CB4CB" },

					-- Comments: dim (inactive text)
					Comment = { fg = "#9CB4CB", italic = true },

					-- Floats / popups
					NormalFloat = { bg = "#080F24" },
					FloatBorder = { fg = c.sapphire, bg = "#080F24" },

					-- Telescope
					TelescopeBorder = { fg = c.blue },
					TelescopePromptBorder = { fg = c.sapphire },
					TelescopeResultsBorder = { fg = c.teal },
					TelescopePreviewBorder = { fg = c.mauve },

					-- Search
					Search = { fg = "#080F24", bg = c.yellow, bold = true },
					IncSearch = { fg = "#080F24", bg = c.sapphire, bold = true },

					-- Selection: muted (borders/selection role)
					Visual = { bg = "#193653" },

					-- Sign column: transparent to respect blur
					SignColumn = { bg = "NONE" },
				}
			end,

			styles = {
				comments = { "italic" },
				conditionals = { "italic" },
				functions = { "bold" },
				keywords = {},
				strings = {},
				variables = {},
				types = { "bold" },
			},

			integrations = {
				cmp = true,
				gitsigns = true,
				neo_tree = true,
				telescope = { enabled = true },
				treesitter = true,
				mini = { enabled = true },
				which_key = false,
				notify = false,
				lsp_trouble = false,
				indent_blankline = {
					enabled = true,
					scope_color = "sapphire",
				},
			},
		})

		vim.cmd.colorscheme("catppuccin")
	end,
}
