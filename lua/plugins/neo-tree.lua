return {
	"nvim-neo-tree/neo-tree.nvim",
	branch = "v3.x",
	commit = "1a14083046d96e88e361d1da00761c40d45012f3",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
		"MunifTanjim/nui.nvim",
		-- "3rd/image.nvim", -- Optional image support in preview window: See `# Preview Mode` for more information
	},
	config = function()
		-- Key maps for Neo-tree with toggle functionality
		vim.keymap.set("n", "<C-n>", ":Neotree toggle<CR>", { noremap = true, silent = true })
	end,
}
