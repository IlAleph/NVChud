return{
	--installing telescope and configuration of telescope
	{
	    'nvim-telescope/telescope.nvim', version = '*',
	    lazy = false,
	    dependencies = {
		'nvim-lua/plenary.nvim',
		-- optional but recommended
		{ 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
	    },
		keys = {
			{"<leader>tf", "<cmd>Telescope find_files<cr>", desc = "Telescope find files"},
			{"<leader>tg", "<cmd>Telescope live_grep<cr>", desc = "Telescope live grep"},
			{"<leader>tb", "<cmd>Telescope buffers<cr>", desc = "Telescope buffers"},
			{"<leader>th", "<cmd>Telescope help_tags<cr>", desc = "Telescope help tags"},
		},
		opts = {},
	},

}
