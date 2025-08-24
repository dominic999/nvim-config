-- return { 
--   "catppuccin/nvim",
--   name = "catppuccin",
--   priority = 1000,
--   config = function()
--     vim.cmd.colorscheme "catppuccin"
--   end
--     
-- }
--
return {
  "nyoom-engineering/oxocarbon.nvim",
  name = "oxocarbon",
  priority = 1000,
  config = function ()
    vim.opt.background = "dark"
    vim.cmd.colorscheme "oxocarbon"
    
  end

  -- Add in any other configuration; 
  --   event = foo, 
  --   config = bar
  --   end,
}
