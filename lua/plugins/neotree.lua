return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    "nvim-tree/nvim-web-devicons", 
  },
  lazy = false,
  config = function()
    require("neo-tree").setup({
      default_component_configs = {
        icon = {
          enabled = true,
          folder_closed = "",
          folder_open = "",
          folder_empty = "",
          default = "", -- icon pentru fișiere
        },
        git_status = {
          symbols = {
            added     = "",
            modified  = "",
            deleted   = "",
            renamed   = "",
            untracked = "",
          },
        },
      },
    })
    vim.keymap.set("n", "<leader>e", ":Neotree filesystem toggle right<CR>", {})
    vim.keymap.set("n", "<leader>w", ":Neotree filesystem focus<CR>", {})
  end
}
