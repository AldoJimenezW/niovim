-- ~/.config/nvim/lua/plugins/lsp.lua
-- Language servers via Mason + Neovim's native vim.lsp config API (0.11+).

return {
  "neovim/nvim-lspconfig",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    { "mason-org/mason.nvim", opts = {} },
    "mason-org/mason-lspconfig.nvim",
    { "saghen/blink.cmp",     version = "1" }, -- pin v1 (v2 needs a separate blink.lib)
  },
  config = function()
    -- How diagnostics (errors/warnings) look in the gutter and inline.
    vim.diagnostic.config({
      virtual_text = true,
      severity_sort = true,
      float = { border = "rounded", source = true },
      signs = {
        text = {
          [vim.diagnostic.severity.ERROR] = "✘",
          [vim.diagnostic.severity.WARN] = "▲",
          [vim.diagnostic.severity.HINT] = "⚑",
          [vim.diagnostic.severity.INFO] = "»",
        },
      },
    })

    -- Diagnostic navigation (works globally, no server needed).
    vim.keymap.set("n", "[d", function() vim.diagnostic.jump({ count = -1 }) end, { desc = "Previous diagnostic" })
    vim.keymap.set("n", "]d", function() vim.diagnostic.jump({ count = 1 }) end, { desc = "Next diagnostic" })
    vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostic" })

    -- Buffer-local keymaps + inlay hints, enabled only when a server attaches.
    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("user-lsp-attach", { clear = true }),
      callback = function(event)
        local function map(keys, fn, desc)
          vim.keymap.set("n", keys, fn, { buffer = event.buf, desc = "LSP: " .. desc })
        end
        map("gd", vim.lsp.buf.definition, "Go to definition")
        map("gD", vim.lsp.buf.declaration, "Go to declaration")
        map("gr", vim.lsp.buf.references, "References")
        map("gi", vim.lsp.buf.implementation, "Implementations")
        map("K", vim.lsp.buf.hover, "Hover documentation")
        map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
        map("<leader>ca", vim.lsp.buf.code_action, "Code action")

        -- Inlay hints on by default, with a toggle.
        vim.lsp.inlay_hint.enable(true, { bufnr = event.buf })
        map("<leader>th", function()
          vim.lsp.inlay_hint.enable(
            not vim.lsp.inlay_hint.is_enabled({ bufnr = event.buf }),
            { bufnr = event.buf }
          )
        end, "Toggle inlay hints")
      end,
    })

    -- Tell every server what blink.cmp can do, so completion is richer.
    -- Guarded with pcall so a blink problem never takes down the whole LSP config.
    local ok, blink = pcall(require, "blink.cmp")
    if ok then
      vim.lsp.config("*", { capabilities = blink.get_lsp_capabilities() })
    end

    -- ── Per-server settings ─────────────────────────────────────────────

    -- Lua (tuned for editing your Neovim config).
    vim.lsp.config("lua_ls", {
      settings = {
        Lua = {
          runtime = { version = "LuaJIT" },
          diagnostics = { globals = { "vim" } },
          workspace = {
            library = vim.api.nvim_get_runtime_file("", true),
            checkThirdParty = false,
          },
          telemetry = { enable = false },
        },
      },
    })

    -- Path to the Vue language server that Mason installs (needed for hybrid mode).
    local vue_language_server_path = vim.fn.stdpath("data")
        .. "/mason/packages/vue-language-server/node_modules/@vue/language-server"

    -- The Vue TypeScript plugin lets the TS server understand .vue files.
    local vue_plugin = {
      name = "@vue/typescript-plugin",
      location = vue_language_server_path,
      languages = { "vue" },
      configNamespace = "typescript",
    }

    -- TypeScript/JavaScript: React, Next.js, NestJS... and Vue (hybrid mode).
    vim.lsp.config("vtsls", {
      filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "vue" },
      settings = {
        vtsls = {
          tsserver = { globalPlugins = { vue_plugin } },
        },
      },
    })

    -- Vue: handles <template> and <style>. lspconfig wires it to vtsls for you.
    vim.lsp.config("vue_ls", {})

    -- Go
    vim.lsp.config("gopls", {
      settings = {
        gopls = {
          analyses = { unusedparams = true },
          staticcheck = true,
          hints = {
            assignVariableTypes = true,
            compositeLiteralFields = true,
            constantValues = true,
            functionTypeParameters = true,
            parameterNames = true,
            rangeVariableTypes = true,
          },
        },
      },
    })

    -- Rust
    vim.lsp.config("rust_analyzer", {
      settings = {
        ["rust-analyzer"] = {
          cargo = { allFeatures = true },
          checkOnSave = true,
          check = { command = "clippy" },
        },
      },
    })

    -- The rest use lspconfig's sensible defaults, so no extra config is needed:
    -- angularls, html, cssls, tailwindcss, emmet_language_server, eslint, jsonls.

    -- Mason installs the binaries; mason-lspconfig auto-enables installed servers.
    require("mason-lspconfig").setup({
      ensure_installed = {
        "lua_ls",
        -- Web
        "vtsls",
        "vue_ls",
        "angularls",
        "html",
        "cssls",
        "tailwindcss",
        "emmet_language_server",
        "eslint",
        "jsonls",
        -- Systems / backend
        "gopls",
        "rust_analyzer",
      },
    })
  end,
}
