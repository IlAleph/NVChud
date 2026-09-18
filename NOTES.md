#LSP neovim -v > 0.11.0 tutorial:

-you must have the lsp configuration in the directory lsp.
-you must name the config file the name of the lsp with lua extension. Example: ./lsp/clangd.lua

-nvm now you need to add the language server that you want to install inside mason-lspconfig ensure_installed (it is found inside mason.lua)

Plugins to keep in mind:

1) snacks.nvim: it has file explorer and a lot more qol  
