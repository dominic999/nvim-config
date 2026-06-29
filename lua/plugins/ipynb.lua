return {
  dir = vim.fn.expand("~/projects/nvim-ipynb"),
  name = "nvim-ipynb",
  lazy = false,
  config = function()
    require("ipynb").setup()
  end,
}
