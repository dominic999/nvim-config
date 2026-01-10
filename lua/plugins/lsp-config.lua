return { -- --
  {
    "mason-org/mason.nvim",
    opts = {}
  },

  {
    "mason-org/mason-lspconfig.nvim",
    opts = {
      ensure_installed = {"vtsls", "eslint", "jsonls", "emmet_ls"}
    },
    dependencies = {
      { 
        "mason-org/mason.nvim", opts = {} 
      },
      "neovim/nvim-lspconfig",
    }
  },
  --
  {
    "neovim/nvim-lspconfig",
    config = function ()
      local lspconfig = require("lspconfig")
      local configs = require('lspconfig/configs')
      local capabilities = vim.lsp.protocol.make_client_capabilities()
      capabilities.textDocument.completion.completionItem.snippetSupport = true

      -- lspconfig.ts_ls.setup({
      --   capabilities = capabilities,
      --   init_options = {
      --     preferences = {
      --       includeCompletionsForModuleExports = true,
      --       includeCompletionsForImportStatements = true,
      --       importModuleSpecifierPreference = "non-relative", -- sau "relative"
      --       quotePreference = "single",
      --     },
      --   },
      --
      -- })
      -- lspconfig.bacon_ls.setup({})
      -- lspconfig.ast_grep.setup({})
      -- lspconfig.clangd.setup({})
      --
      lspconfig.vtsls.setup({
        capabilities = capabilities,
        -- setează Node ca target + preferințe de import/quotes
        settings = {
          typescript = {
            updateImportsOnFileMove = { enabled = "always" },
            preferences = {
              importModuleSpecifier = "non-relative", -- "relative" dacă preferi
              quoteStyle = "single",
              includePackageJsonAutoImports = "on",
            },
            inlayHints = {
              parameterNames = { enabled = "literals" },
              variableTypes = { enabled = true },
              propertyDeclarationTypes = { enabled = true },
              functionLikeReturnTypes = { enabled = true },
              enumMemberValues = { enabled = true },
            },
            tsserver = {
              -- utile pentru ESM/Node16
              experimental = { enableProjectDiagnostics = true },
            },
          },
          javascript = {
            preferences = { quoteStyle = "single" },
          },
        },
        on_attach = function(client, bufnr)
          -- dacă formatezi cu Prettier, poți dezactiva formatul din LSP:
          -- client.server_capabilities.documentFormattingProvider = false
          local map = function(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = desc })
          end
          map("n","K",  vim.lsp.buf.hover, "Hover")
          map("n","gd", vim.lsp.buf.definition, "Go to def")
          map("n","gr", vim.lsp.buf.references, "Refs")
          map({"n","v"},"<leader>ca", vim.lsp.buf.code_action, "Code action")
          map("n","<leader>rn", vim.lsp.buf.rename, "Rename")
        end,
      })

      lspconfig.eslint.setup({
        capabilities = capabilities,
        settings = {
          -- rulează auto-fix la salvare, dacă vrei:
          codeActionOnSave = { enable = true, mode = "all" },
          format = false, -- lasă formatul pentru Prettier/Conform, dacă folosești
        },
      })

      -- JSON
      lspconfig.jsonls.setup({ capabilities = capabilities })

      lspconfig.emmet_ls.setup({
        capabilities = capabilities,
        filetypes = { "css", "eruby", "html", "javascript", "javascriptreact", "less", "sass", "scss", "svelte", "pug", "typescriptreact", "vue" },
        init_options = {
          html = {
            options = {
              ["bem.enabled"] = true,
            },
          },
        }
      })

      vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
      vim.keymap.set("n", "gd", vim.lsp.buf.definition, {})
      vim.keymap.set({"n", "v"}, "<leader>ca", vim.lsp.buf.code_action, {})
      vim.keymap.set({"n"}, "<leader>r", vim.lsp.buf.rename, {})

    end
  }
  -- {
  --   "neovim/nvim-lspconfig",
  --   dependencies = {'saghen/blink.cmp'},
  --   config = function()
  --     require("lspconfig").lua_ls.setup {}
  --   end,
  -- }
}
