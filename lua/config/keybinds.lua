--this could be implemented in a fancy way but I cannot bare to read more of lua code and neovim's docs
vim.keymap.set("n","<leader>wh", "<cmd>split<cr>")
vim.keymap.set("n","<leader>wv", "<cmd>vsplit<cr>")

vim.keymap.set("n", "<C-h>", "<cmd>wincmd h<cr>")
vim.keymap.set("n", "<C-j>", "<cmd>wincmd j<cr>")
vim.keymap.set("n", "<C-k>", "<cmd>wincmd k<cr>")
vim.keymap.set("n", "<C-l>", "<cmd>wincmd l<cr>")
vim.keymap.set("n", "C-c", '"+y')
vim.keymap.set("n", "C-p", '"+p')
