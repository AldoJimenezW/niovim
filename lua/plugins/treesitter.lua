-- ~/.config/nvim/lua/plugins/treesitter.lua
-- Syntax highlighting & indentation powered by Tree-sitter.
-- Neovim 0.12 requires the rewritten `main` branch; the old `master` is frozen.
-- Needs the `tree-sitter` CLI and a C compiler on PATH to build parsers.

return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",      -- the rewrite; mandatory on 0.12
  lazy = false,         -- load at startup
  build = ":TSUpdate",  -- rebuild parsers when the plugin updates

  init = function()
    -- The rewrite no longer auto-enables features, so we turn on highlighting
    -- and indentation per buffer with a FileType autocmd. We do it in `init`
    -- so it also catches the very first file opened from the command line.
    vim.api.nvim_create_autocmd("FileType", {
      group = vim.api.nvim_create_augroup("user-treesitter", { clear = true }),
      callback = function()
        -- Start treesitter highlighting; pcall ignores filetypes with no parser.
        pcall(vim.treesitter.start)
        -- Use treesitter for indentation in this buffer.
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
      end,
    })
  end,

  config = function()
    require("nvim-treesitter").setup()

    -- Parsers we want for this stack.
    local ensure_installed = {
      "lua", "vim", "vimdoc", "query",
      "javascript", "typescript", "tsx", "vue",
      "html", "css", "scss",
      "json", "yaml", "toml",
      "go", "gomod", "gosum", "gowork",
      "rust",
      "markdown", "markdown_inline", "bash", "dockerfile", "sql",
    }

    -- Install only what's missing, so we don't recompile everything on startup.
    local installed = require("nvim-treesitter.config").get_installed()
    local to_install = vim.iter(ensure_installed)
      :filter(function(parser)
        return not vim.tbl_contains(installed, parser)
      end)
      :totable()

    if #to_install > 0 then
      require("nvim-treesitter").install(to_install)
    end
  end,
}
