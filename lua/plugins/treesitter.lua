return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  build = ":TSUpdate",
  lazy = false,
  config = function()
    -- NU instala la fiecare startup (provoaca build + CPU spike).
    -- Instaleaza o data manual: :TSInstall python lua markdown markdown_inline
    vim.api.nvim_create_autocmd("FileType", {
      pattern = { "python", "lua", "markdown" },
      callback = function()
        pcall(vim.treesitter.start)
      end,
    })
  end,
}
