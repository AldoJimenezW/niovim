-- ~/.config/nvim/lua/plugins/telescope.lua
-- Fuzzy finder: files, live grep, buffers, help, etc.

return {
  "nvim-telescope/telescope.nvim",
  branch = "0.1.x",
  cmd = "Telescope", -- lazy-load when a :Telescope command runs...
  dependencies = {
    "nvim-lua/plenary.nvim", -- required Lua utility library used by telescope
    -- Native fzf sorter: much faster matching. Needs `make` + a C compiler.
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
  },
  keys = {
    -- ...or when one of these keys is pressed (also triggers lazy-loading).
    { "<leader>ff", "<cmd>Telescope find_files<CR>", desc = "Find files" },
    { "<leader>fg", "<cmd>Telescope live_grep<CR>", desc = "Grep text" },
    { "<leader>fb", "<cmd>Telescope buffers<CR>", desc = "Open buffers" },
    { "<leader>fr", "<cmd>Telescope oldfiles<CR>", desc = "Recent files" },
    { "<leader>fh", "<cmd>Telescope help_tags<CR>", desc = "Help tags" },
  },
  config = function()
    local telescope = require("telescope")
    telescope.setup({
      defaults = {
        path_display = { "truncate" },
        preview = {
          -- Workaround: telescope 0.1.x calls a removed treesitter API
          -- (ft_to_lang) when highlighting previews, which crashes with the
          -- nvim-treesitter `main` branch. Fall back to regex syntax instead.
          treesitter = false,
        },
        mappings = {
          -- Inside the picker, Ctrl-j/k move the selection (matches our window nav).
          i = {
            ["<C-j>"] = "move_selection_next",
            ["<C-k>"] = "move_selection_previous",
          },
        },
      },
      pickers = {
        find_files = { hidden = true }, -- include dotfiles in results
      },
    })
    -- Enable the native fzf sorter if it compiled successfully.
    pcall(telescope.load_extension, "fzf")
  end,
}
