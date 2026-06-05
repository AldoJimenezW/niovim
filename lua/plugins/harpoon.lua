-- ~/.config/nvim/lua/plugins/harpoon.lua
-- Harpoon: pin important buffers and jump between them instantly.
-- All mappings live under the <leader>h namespace.

return {
  "ThePrimeagen/harpoon",
  branch = "harpoon2", -- the current rewrite; the old API is deprecated
  dependencies = { "nvim-lua/plenary.nvim" },
  keys = {
    -- Mark the current buffer (add it to the list).
    {
      "<leader>hm",
      function() require("harpoon"):list():add() end,
      desc = "Harpoon: mark buffer",
    },
    -- View the list (toggle the quick menu: reorder by moving lines, delete with dd).
    {
      "<leader>ha",
      function()
        local harpoon = require("harpoon")
        harpoon.ui:toggle_quick_menu(harpoon:list())
      end,
      desc = "Harpoon: view list",
    },
    -- Cycle through marks.
    {
      "<leader>hn",
      function() require("harpoon"):list():next() end,
      desc = "Harpoon: next mark",
    },
    {
      "<leader>hp",
      function() require("harpoon"):list():prev() end,
      desc = "Harpoon: previous mark",
    },
    -- Jump straight to a specific slot.
    { "<leader>h1", function() require("harpoon"):list():select(1) end, desc = "Harpoon: go to 1" },
    { "<leader>h2", function() require("harpoon"):list():select(2) end, desc = "Harpoon: go to 2" },
    { "<leader>h3", function() require("harpoon"):list():select(3) end, desc = "Harpoon: go to 3" },
    { "<leader>h4", function() require("harpoon"):list():select(4) end, desc = "Harpoon: go to 4" },
  },
  config = function()
    require("harpoon"):setup()
  end,
}
