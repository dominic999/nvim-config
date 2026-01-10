vim.cmd("set expandtab")
vim.cmd("set tabstop=4")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")
vim.cmd("set relativenumber")
vim.cmd("se nu")
vim.cmd("set nowrap")
vim.keymap.set("n", "<leader>t", function()
  vim.cmd("tabnew")
end
)
vim.api.nvim_set_keymap("i", "jk", "<Esc>", {
  noremap = true, 
  silent = true
})
vim.api.nvim_set_keymap("c", "jk", "<Esc>", {
  noremap = true, 
  silent = true
})
vim.api.nvim_set_keymap("t", "jk", "<Esc>", {
  noremap = true, 
  silent = true
})
vim.api.nvim_set_keymap("i", "kj", "<Esc>", {
  noremap = true, 
  silent = true
})
vim.api.nvim_set_keymap("c", "kj", "<Esc>", {
  noremap = true, 
  silent = true
})
vim.api.nvim_set_keymap("t", "kj", "<Esc>", {
  noremap = true, 
  silent = true
})
vim.opt.clipboard = "unnamedplus";
vim.keymap.set("n", "<leader>d", function()
  vim.diagnostic.open_float(nil, { border = "rounded" })
end, { desc = "Open diagnostics float", silent = true })
vim.diagnostic.config({virtual_text=true})
vim.diagnostic.config({
  severity_sort = true,
  virtual_text = {
    severity = { min = vim.diagnostic.severity.ERROR },
  },
  signs = {
    severity = { min = vim.diagnostic.severity.ERROR },
  },
  underline = {
    severity = { min = vim.diagnostic.severity.ERROR },
  },
  float = {
    severity = { min = vim.diagnostic.severity.WARN },
  },
})

