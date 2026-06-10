return {
  "nvim-tree/nvim-tree.lua",
  version = "*",
  lazy = false,
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  config = function()
    require("nvim-tree").setup {
	actions = {
	    open_file = {
		quit_on_open = false,
		resize_window = true,
		window_picker = {
		    enable = true,
		    chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZ1234567890",
		    exclude = {
                    filetype = { "notify", "packer", "qf", "diff", "help" },
                    buftype = { "terminal", "nofile" },
		    },
		},
	    },
	},
    }
  end,
}
