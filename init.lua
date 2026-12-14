print("Hello nvim")

require("config.lazy")
require("config.keybinds")
require("config.lspkeymap")
require("config.randomVimConfigs")
require("config.keyClues")
require("lualine.themes.theme1")

vim.cmd.colorscheme("oxocarbon")

--uncomment this line if you use dankshell 
--vim.cmd.colorscheme("dms")
