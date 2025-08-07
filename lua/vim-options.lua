vim.cmd("set expandtab")
vim.cmd("set tabstop=4")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")
vim.cmd("set relativenumber")
vim.keymap.set("n", "<leader>cb", vim.diagnostic.open_float, {})
vim.g.mapleader = ","
vim.g.maplocalleader = ","
