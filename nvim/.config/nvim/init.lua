-- Set leader key
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Import local configs
require("config.options")
require("config.keymaps")
require("config.autocmds")
require("config.commands")

-- [[ Install `lazy.nvim` plugin manager ]]
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
local lazyrepo = "https://github.com/folke/lazy.nvim.git"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  local out = vim.fn.system({ 'git', 'clone', '--filter=blob:none', '--branch=stable', lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    error('Error cloning lazy.nvim:\n' .. out)
  end
end
vim.opt.rtp:prepend(lazypath)

-- [[ Load plugin specs from lua/plugins/ ]]
require("lazy").setup({
  spec = {
    { import = "plugins" },
  },
  checker = { enabled = true }, -- optional: check for plugin updates
})
