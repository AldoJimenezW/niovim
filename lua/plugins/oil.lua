-- ~/.config/nvim/lua/plugins/oil.lua
-- Oil: edit the filesystem like a normal buffer (a better netrw).

return {
  "stevearc/oil.nvim",
  dependencies = { "nvim-tree/nvim-web-devicons" }, -- file icons (needs a Nerd Font)
  -- Load at startup so Oil can replace netrw and handle `nvim <dir>`.
  lazy = false,
  keys = {
    -- Idiomatic Oil mapping: open the PARENT directory of the current file.
    { "-", "<cmd>Oil<CR>", desc = "Open parent directory (Oil)" },
    -- Keep your muscle memory: <leader>pv now opens Oil instead of netrw.
    { "<leader>pv", "<cmd>Oil<CR>", desc = "Open file explorer (Oil)" },
  },
  opts = {
    default_file_explorer = true,        -- take over from netrw
    view_options = { show_hidden = true }, -- show dotfiles
    keymaps = {
      ["q"] = "actions.close",           -- close Oil with q
    },
  },
}
