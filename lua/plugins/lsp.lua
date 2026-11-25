return {
  {
    "neovim/nvim-lspconfig",
    dependencies = {
      {
        "folke/lazydev.nvim",
        ft = "lua",
        opts = {
          library = {
            { path = "${3rd}/luv/library", words = { "vim%.uv" } },
          },
        },
      },
    },
    config = function()
 --     local capabilities = require("blink.cmp").get_lsp_capabilities()

      -- Enable servers
      vim.lsp.enable({
        "lua_ls",
        "emmet_language_server",
	"cssls",
	"ts_ls",
	"lemminx",
	"sqls",
	"zls",
      })
    end,
  },

  {
    "mason-org/mason.nvim",
    opts = {},
  },
}
