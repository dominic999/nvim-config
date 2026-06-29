
return {

  {
    "mason-org/mason.nvim",
    opts = {},
  },

  {
    "mason-org/mason-lspconfig.nvim",
    opts = {
      -- NU porni automat toate serverele instalate (ex: codebook spell-checker
      -- se atasa pe markdown si manca CPU). Pornim doar ce configuram explicit jos.
      automatic_enable = false,
      ensure_installed = {
        -- doar ce chiar folosești frecvent
        "lua_ls",
        "ts_ls",
        "eslint",
        "tailwindcss",
        "emmet_language_server",
        "ast_grep",
        "jdtls",
        "rust_analyzer",
        -- restul le poți adăuga la nevoie:
        -- "basedpyright",
        -- "clangd",
        -- "bqls",
        -- "ast_grep",
      },
    },
    dependencies = {
      { "mason-org/mason.nvim", opts = {} },
      "neovim/nvim-lspconfig",
    },
  },

  {
    "neovim/nvim-lspconfig",
    config = function()
      local lspconfig = require("lspconfig")

      local capabilities = vim.lsp.protocol.make_client_capabilities()
      capabilities.textDocument.completion.completionItem.snippetSupport = true

      -- Lua (config nvim)
      lspconfig.lua_ls.setup({
        capabilities = capabilities,
      })

      -- TS/JS – SINGURUL LSP de TS/JS pe care-l vrem
      lspconfig.ts_ls.setup({
        capabilities = capabilities,
        flags = {
          debounce_text_changes = 200,
        },
        single_file_support = false,
        -- root_dir și restul le las default (tsconfig/package.json/.git)
      })

      lspconfig.ast_grep.setup({
        capabilities = capabilities,
        flags = {
          debounce_text_changes = 200,
        },
        single_file_support = false,
        -- root_dir și restul le las default (tsconfig/package.json/.git)
      })

      -- ESLint – nu mai lint-uim "onType", doar la save / când vrei tu
      lspconfig.eslint.setup({
        capabilities = capabilities,
        settings = {
          codeActionOnSave = {
            enable = false, -- pune true dacă vrei autofix la save
            mode = "all",
          },
          format = false,   -- formatul îl las pe prettier
          run = "onSave",   -- CHEIE: nu mai face lint la fiecare keypress
        },
      })

      -- Tailwind – OK, doar mic mod de a nu abuza de CPU
      lspconfig.tailwindcss.setup({
        capabilities = capabilities,
        flags = {
          debounce_text_changes = 300,
        },
        -- doar fisiere web; default include markdown -> manca CPU pe .md
        filetypes = {
          "html",
          "css",
          "scss",
          "javascript",
          "javascriptreact",
          "typescript",
          "typescriptreact",
          "vue",
          "svelte",
        },
      })

      -- Emmet – alegem DOAR emmet_language_server, nu și emmet_ls
      lspconfig.emmet_language_server.setup({
        capabilities = capabilities,
        filetypes = {
          "html",
          "css",
          "javascriptreact",
          "typescriptreact",
        },
      })

      -- Scoatem complet emmet_ls și codebook din configul LSP
      -- Dacă vrei să le mai folosești, le poți configura în alt fișier,
      -- dar nu global pe toate proiectele.

      -- Rust
      lspconfig.rust_analyzer.setup({
        capabilities = capabilities,
        settings = {
          ["rust-analyzer"] = {
            checkOnSave = true,
          },
        },
      })

      -- clangd – dacă vrei să rămână pentru C/C++
      lspconfig.clangd.setup({
        capabilities = capabilities,
        filetypes = { "c", "cpp" },
      })


      -- keymaps LSP
      vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
      vim.keymap.set("n", "gd", vim.lsp.buf.definition, {})
      vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, {})
      vim.keymap.set("n", "<leader>d", function()
        vim.diagnostic.open_float()
      end, {})
      vim.keymap.set("n", "<leader>r", vim.lsp.buf.rename, {})
    end,
  },

}
