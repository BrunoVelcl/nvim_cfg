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
    {
	'MeanderingProgrammer/render-markdown.nvim',
	ft = {'markdown', 'quatro'},
	dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.nvim' },            -- if you use the mini.nvim suite
	-- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-mini/mini.icons' },        -- if you use standalone mini plugins
	-- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
	---@module 'render-markdown'
	---@type render.md.UserConfig
	opts = {},
	config = function ()
	    require('render-markdown').setup({
		render_modes = {'n', 'c', 't'},
	    })
	end
    }
}
