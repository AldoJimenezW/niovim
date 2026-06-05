-- ~/.config/nvim/lua/plugins/colorscheme.lua
-- Color scheme. Loaded eagerly and early so we never see the default theme flash.

return {
  "ellisonleao/gruvbox.nvim", -- the maintained Lua port of gruvbox
  lazy = false,               -- load it at startup, not on demand
  priority = 1000,            -- load it before everything else
  opts = {
    contrast = "hard",        -- "hard", "soft", or "" for the default contrast
    transparent_mode = false, -- set true to use your terminal's background
  },
  config = function(_, opts)
    require("gruvbox").setup(opts)
    vim.o.background = "dark"  -- gruvbox ships light + dark; pick dark
    vim.cmd.colorscheme("gruvbox")
  end,
}
