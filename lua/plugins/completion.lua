-- ~/.config/nvim/lua/plugins/completion.lua
-- Autocompletion with blink.cmp (pinned to the stable v1 branch).

return {
  "saghen/blink.cmp",
  branch = "v1", -- v2 needs a separate blink.lib; the v1 branch does not
  dependencies = { "rafamadriz/friendly-snippets" },
  event = "InsertEnter",
  opts = {
    keymap = {
      preset = "default", -- <C-y> accept, <C-n>/<C-p> select, <C-e> hide
      ["<CR>"] = { "accept", "fallback" },
      ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
      ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
    },
    appearance = { nerd_font_variant = "mono" },
    completion = {
      documentation = { auto_show = true, auto_show_delay_ms = 200 },
      menu = { border = "rounded" },
    },
    sources = {
      default = { "lsp", "path", "snippets", "buffer" },
    },
    -- Pure-Lua fuzzy matcher: no prebuilt binary, no Rust build, no version pinning.
    fuzzy = { implementation = "lua" },
  },
}
