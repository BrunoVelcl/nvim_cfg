return {
    { 
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000, 
    config = function() 
	require("catppuccin").setup({
	    flavour = "mocha", -- latte, frappe, macchiato, mocha
	    transparent_background = true,
	    term_colors = true,
	})
    vim.cmd.colorscheme "catppuccin"
end 
    },

    {
    'nvim-lualine/lualine.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },
    config = function ()
    	require("lualine").setup {
	    options = {
		icons_enabled = true,
		theme = "tomorrow_night",
	    }
	}
    end
    },
}
