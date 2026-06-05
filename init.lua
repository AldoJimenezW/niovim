-- ~/.config/nvim/init.lua
-- Starting point of the config.

-- We put "leader" key as space (personal preference).
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- At this point we can add out configuration:
require("config.options")
require("config.keymaps")
require("config.lazy")

