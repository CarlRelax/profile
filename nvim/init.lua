require("config.options")

-- vim.env.PATH = vim.fn.stdpath("home") .. "/.local/bin:" .. vim.env.PATH
local docker_path = "/usr/bin"
if not string.find(vim.env.PATH, docker_path, 1, true) then
  vim.env.PATH = docker_path .. ":" .. vim.env.PATH
end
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

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

vim.opt.termguicolors = true
-- Setup lazy.nvim
require("lazy").setup({
  spec = {
    -- import your plugins
    { import = "plugins" },
  },
  -- Configure any other settings here. See the documentation for more details.
  -- colorscheme that will be used when installing plugins.
  install = { colorscheme = { "Tokyonight-moon" } },
  -- automatically check for plugin updates
  checker = { enabled = true },
  ui = { border = "rounded" },
})

require("config.keymaps")
require("config.autocmd")
