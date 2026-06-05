-- ~/.config/nvim/lua/plugins/ui.lua
-- Statusline.

return {
  "nvim-lualine/lualine.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  event = "VeryLazy",
  opts = {
    options = {
      theme = "auto",
      component_separators = "|",
      section_separators = "",
      globalstatus = true,
    },
  },
}
