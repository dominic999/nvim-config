return {
  {
    "neanias/everforest-nvim",
    version = false,
    lazy = false,
    priority = 2000, -- load early
    config = function()
      require("everforest").setup({
        background = "medium",
        italics = true,
        transparent_background_level = 1,
      })
      vim.cmd.colorscheme("everforest")
    end,
  },
}

