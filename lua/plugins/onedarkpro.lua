-- Lazy
return {
  "olimorris/onedarkpro.nvim",
  priority = 1000,
  config = function()
    vim.cmd("colorscheme onedark_dark")
    require("onedarkpro").setup({
      colors = {
        red = "#FF0000"
      }
    })
  end,
}


