--this could be implemented in a fancy way but I cannot bare to read more of lua code and neovim's docs

--window configs
vim.keymap.set("n", "<leader>wh", "<cmd>split<cr>")
vim.keymap.set("n", "<leader>wv", "<cmd>vsplit<cr>")
vim.keymap.set("n", "<leader>wd", "<cmd>close<cr>")
vim.keymap.set("n", "<leader>ws", "<cmd>WinShift<cr>")

vim.keymap.set("n", "<C-h>", "<cmd>wincmd h<cr>")
vim.keymap.set("n", "<C-j>", "<cmd>wincmd j<cr>")
vim.keymap.set("n", "<C-k>", "<cmd>wincmd k<cr>")
vim.keymap.set("n", "<C-l>", "<cmd>wincmd l<cr>")
vim.keymap.set("n", "<C-S-k>", "<cmd>wincmd +<cr>")
vim.keymap.set("n", "<C-S-j>", "<cmd>wincmd -<cr>")
vim.keymap.set("n", "<C-S-l>", "<cmd>wincmd > <cr>")
vim.keymap.set("n", "<C-S-h>", "<cmd>wincmd < <cr>")

--added copy and paste keybinds to neovim
vim.keymap.set("v", "C-c", '"+y')
vim.keymap.set("n", "C-p", '"+p')

--key to return to dashboard 
vim.keymap.set("n", "<leader>sZ", "<cmd>lua Snacks.dashboard()<cr>")
