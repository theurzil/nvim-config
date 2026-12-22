return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		local c = {
			void = "#080F24",
			deep = "#132338",
			surface = "#132338",
			muted = "#193653",
			dim = "#9CB4CB",
			text = "#C5D9ED",
			subtext = "#9CB4CB",
			cyan = "#40D9E6",
			teal = "#87E7EF",
			blue = "#38A5F5",
			purple = "#B49AF5",
			green = "#56E6B5",
			yellow = "#F2C66D",
			red = "#F07189",
		}

		local theme = {
			normal = {
				a = { fg = c.void, bg = c.cyan, gui = "bold" },
				b = { fg = c.text, bg = c.surface },
				c = { fg = c.subtext, bg = "NONE" },
				x = { fg = c.dim, bg = "NONE" },
				y = { fg = c.text, bg = c.surface },
				z = { fg = c.void, bg = c.teal, gui = "bold" },
			},
			insert = {
				a = { fg = c.void, bg = c.green, gui = "bold" },
				b = { fg = c.text, bg = c.surface },
			},
			visual = {
				a = { fg = c.void, bg = c.purple, gui = "bold" },
				b = { fg = c.text, bg = c.surface },
			},
			replace = {
				a = { fg = c.void, bg = c.red, gui = "bold" },
				b = { fg = c.text, bg = c.surface },
			},
			command = {
				a = { fg = c.void, bg = c.yellow, gui = "bold" },
				b = { fg = c.text, bg = c.surface },
			},
			inactive = {
				a = { fg = c.dim, bg = c.deep },
				b = { fg = c.dim, bg = c.deep },
				c = { fg = c.dim, bg = "NONE" },
			},
		}

		require("lualine").setup({
			options = {
				theme = theme,
				component_separators = { left = "", right = "" },
				section_separators = { left = "", right = "" },
				globalstatus = true,
			},
			sections = {
				lualine_a = { "mode" },
				lualine_b = { "branch", "diff", "diagnostics" },
				lualine_c = { { "filename", path = 1 } },
				lualine_x = { "filetype" },
				lualine_y = { "progress" },
				lualine_z = { "location" },
			},
			inactive_sections = {
				lualine_c = { { "filename", path = 1 } },
				lualine_x = { "location" },
			},
		})
	end,
}
