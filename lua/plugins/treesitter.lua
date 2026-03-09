return {
	{
		'nvim-treesitter/nvim-treesitter',
		lazy = false,
		build = ':TSUpdate',
		config = function()
			-- require("nvim-treesitter.install").compilers = {"gcc"}
			require("nvim-treesitter.config").setup {
				autoinstall = true,
				highlight = {
					enable = true
				},
			}
		end,
	}
}
