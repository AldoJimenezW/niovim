-- ~/.config/nvim/lua/config/lazy.lua
-- Bootstrap the lazy.nvim plugin manager and load all plugin specs.

-- Where lazy.nvim will live on disk (under ~/.local/share/nvim/lazy/).
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

-- If it isn't installed yet, clone it from GitHub. This only runs once.
if not vim.uv.fs_stat(lazypath) then
  local repo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({
    "git", "clone", "--filter=blob:none", "--branch=stable", repo, lazypath,
  })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
      { out, "WarningMsg" },
    }, true, {})
    os.exit(1)
  end
end

-- Add lazy.nvim to the runtime path so `require("lazy")` can find it.
vim.opt.rtp:prepend(lazypath)

-- Load every spec file under lua/plugins/ and start the plugin manager.
require("lazy").setup({
  spec = {
    { import = "plugins" }, -- auto-imports all files in lua/plugins/
  },
  install = { colorscheme = { "tokyonight" } }, -- theme for the install screen
  checker = { enabled = true, notify = false }, -- background update checks, no nagging
  change_detection = { notify = false },
})
