return {

  {
    "mason-org/mason.nvim",
    opts = {}
  },

  {
    "mason-org/mason-lspconfig.nvim",
    opts = {
      ensure_installed = {"basedpyright",
      "lua_ls",
      "ts_ls",
      "ast_grep",
      "eslint",
      "tailwindcss",
      "emmet_language_server",
      "codebook",
      "air",
      "clangd",
      "bqls"
    },
    },
    dependencies = {
      { 
        "mason-org/mason.nvim", opts = {} 
      },
      "neovim/nvim-lspconfig",
    }
  },

  {
    "neovim/nvim-lspconfig",
    config = function ()
      local configs = require('lspconfig/configs')
      local capabilities = vim.lsp.protocol.make_client_capabilities()
      capabilities.textDocument.completion.completionItem.snippetSupport = true

      vim.lsp.config("lua_ls",{})
      vim.lsp.config("ts_ls",{})
      vim.lsp.config("ast_grep",{})
      vim.lsp.config("codebook", {})
      vim.lsp.config("air", {})
      -- require("lspconfig").clangd.setup({})
      vim.lsp.config("clangd", {
        capabilities = capabilities,
        filetypes = {"c", "cpp"}
      })

      vim.lsp.config("bqls", {
        capabilities = capabilities,
        filetypes = {"sql"}
      })

      vim.lsp.config("emmet_ls", {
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
      vim.keymap.set("n", "<leader>d", ":lua vim.diagnostic.open_float()<CR>")
      vim.keymap.set("n", "<leader>r", ":lua vim.lsp.buf.rename()<CR>")

    end
  }

}
