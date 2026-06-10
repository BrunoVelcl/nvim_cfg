-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\nPress any key to exit..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end
vim.opt.rtp:prepend(lazypath)

-- Make sure to setup `mapleader` and `maplocalleader` before
-- loading lazy.nvim so that mappings are correct.
-- This is also a good place to setup other settings (vim.opt)

-- ***KEYBINDS***
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Spellcheck toggler
local spellcheck_languages = {
    {
	name = "Croatian",
	option = "hr",
    },
    {
	name = "English",
	option = "en",
    },
}

local spellcheck_language_idx = 0

local function spellcheck_toggle()
    feedback = "Spellcheck: "
    limit = #spellcheck_languages
    spellcheck_language_idx = spellcheck_language_idx + 1
    if spellcheck_language_idx > limit then
	spellcheck_language_idx = 0
	vim.opt.spell = false
	vim.opt.spelllang = { nil }
	print (feedback .. "OFF")
    else
	vim.opt.spell = true
	vim.opt.spelllang = { spellcheck_languages[spellcheck_language_idx].option }
	print(feedback .. spellcheck_languages[spellcheck_language_idx].name)
    end
end

-- Text formating
local text_format_profiles = {
    {
	name = "E-MAIL",
	textwidth = 72,
	wrap = true,
	linebreak = true,
	formatoptions = "t",
    },
    {
	name = "CODE",
	textwidth = 0,
	wrap = true,
	linebreak = false,
	formatoptions = "",
    },
}

local profile_idx = 0

local function apply_text_format_profile(index)
    profile = text_format_profiles[index]
    vim.opt_local.textwidth = profile.textwidth
    vim.opt_local.wrap = profile.wrap
    vim.opt_local.linebreak = profile.linebreak
    vim.opt_local.formatoptions = "cqj" .. profile.formatoptions
    print("Text format: " .. profile.name)
end

local function toggle_text_format_profile()
    limit = #text_format_profiles
    profile_idx = profile_idx + 1
    if profile_idx > limit then
	profile_idx = 1
    end
    apply_text_format_profile(profile_idx)
end

vim.keymap.set("n", "<leader>sc", spellcheck_toggle, {desc = "Toggle spellcheck"})
vim.keymap.set("n", "<leader>t", toggle_text_format_profile, {desc = "Toggle text format options"} )
vim.keymap.set("n", "<leader>s", "z=", {desc = "Spell suggestions"})
vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float)
vim.opt.spellsuggest = "best,10"

local live_server_running = false

local function toggle_live_server()
  if live_server_running then
    vim.cmd("LiveServerStop")
  else
    vim.cmd("LiveServerStart")
  end
  live_server_running = not live_server_running
end

vim.keymap.set("n", "<leader>ls", toggle_live_server, { desc = "Toggle Live Server" })

local function toggle_nvim_tree()
    -- Use pcall to safely require nvim-tree.api
    local ok, api = pcall(require, "nvim-tree.api")
    if not ok then
        vim.notify("NvimTree is not loaded", vim.log.levels.WARN)
        return
    end

    -- Check if tree is open
    local tree_open = api.tree.is_visible()
    if tree_open then
        api.tree.close()
    else
        api.tree.toggle()
    end
end

vim.keymap.set("n", "<leader>f", toggle_nvim_tree, {desc = "Open nvim-tree file explorer"})

-- Setup lazy.nvim
require("lazy").setup({
  spec = {
	 -- import your plugins
 	{ import = "plugins" },
  },
  -- Configure any other settings here. See the documentation for more details.
  -- colorscheme that will be used when installing plugins.
--  install = { colorscheme = { "habamax" } },
  -- automatically check for plugin updates
--  checker = { enabled = true },
})
