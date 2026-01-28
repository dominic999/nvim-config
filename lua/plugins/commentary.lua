return {
  'numToStr/Comment.nvim',
  opts = {
    -- add any options here
  },

  config = function()
      toggler = {
        ---Line-comment toggle keymap
        line = 'gcc',
        ---Block-comment toggle keymap
        block = 'gbc',
    }

  end
}
