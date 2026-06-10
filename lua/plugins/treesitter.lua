return{
    {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    build = ':TSUpdate',
    config = function()
	require'nvim-treesitter'.setup {
      -- Directory to install parsers and queries to (prepended to `runtimepath` to have priority)
    install_dir = vim.fn.stdpath('data') .. '/site',
    require'nvim-treesitter'.install { 'python', 'javascript', 'typescript', 'tsx', 'zig', 'lua', 'vim', 'markdown', 'csv', 'css', 'html', 'json', 'sql', 'xml' },
    auto_install = true,
    highlight = {
	enable = true,
	additional_vim_regex_highlighting = false,
	},
    }
    end,
    },

    --nvim-ts-autotag
    --closess tags automatically in markup languages
    {
    'windwp/nvim-ts-autotag',
    lazy = false,
    config = function()
	require('nvim-ts-autotag').setup({
	    opts = {
	    -- Defaults
		enable_close = true, -- Auto close tags
		enable_rename = true, -- Auto rename pairs of tags
		enable_close_on_slash = false -- Auto close on trailing </
	    },
	    -- Also override individual filetype configs, these take priority.
	    -- Empty by default, useful if one of the "opts" global settings
	    -- doesn't work well in a specific filetype
	    per_filetype = {
		   --overrides here 
		}
	    })
    end
    },
}
