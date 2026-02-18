vim.cmd("set expandtab")
vim.cmd("set tabstop=4")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")
vim.cmd("set relativenumber")
vim.keymap.set("i", "jk", "<Esc>", { noremap = true, silent = true })
vim.keymap.set("i", "kj", "<Esc>", { noremap = true, silent = true })
vim.keymap.set("n", "<C-d>", "<C-d>zz", { noremap = true, silent = true })
-- vim.keymap.set("n", "f", "s", { remap = true, silent = true })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { noremap = true, silent = true })
vim.keymap.set("i", "<CAPS>", "<Esc>", { noremap = true, silent = true })
vim.cmd("set clipboard+=unnamedplus")
vim.cmd("set number")
vim.cmd("set nowrap");
vim.keymap.set("n", "<leader>t", ":tabnew<CR>")
vim.g.vimtex_view_method = "zathura"
vim.opt.clipboard = "unnamedplus"
vim.g.clipboard = {
  name = "wl-clipboard",
  copy = {
    ["+"] = { "wl-copy", "--trim-newline" },
    ["*"] = { "wl-copy", "--primary", "--trim-newline" },
  },
  paste = {
    ["+"] = { "wl-paste", "--no-newline" },
    ["*"] = { "wl-paste", "--primary", "--no-newline" },
  },
  cache_enabled = true,
}   
vim.keymap.set("n", "<leader>oa", function()
  vim.diagnostic.open_float(nil, { border = "rounded" })
end, 
{ desc = "Open diagnostics float", silent = true })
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

