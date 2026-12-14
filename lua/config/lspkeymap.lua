local keymap = vim.keymaplocal
keymap = vim.keymap                                -- for conciseness
vim.api.nvim_create_autocmd("LspAttach", {
  group = vim.api.nvim_create_augroup("UserLspConfig", {}),
  callback = function(ev)
    -- Buffer local mappings.
    -- See `:help vim.lsp.*` for documentation on any of the below functions
    local opts = { buffer = ev.buf, silent = true }

    -- set keybinds
    opts.desc = "See available code actions"
    keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, opts) -- see available code actions, in visual mode will apply to selection

    opts.desc = "Smart rename"
    keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts) -- smart rename

    opts.desc = "Show line diagnostics"
    keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts) -- show diagnostics for line

    opts.desc = "Go to previous diagnostic"
    keymap.set("n", "[d", function()
      vim.diagnostic.jump({ count = -1, float = true })
    end, opts) -- jump to previous diagnostic in buffer
    --
    opts.desc = "Go to next diagnostic"
    keymap.set("n", "]d", function()
      vim.diagnostic.jump({ count = 1, float = true })
    end, opts) -- jump to next diagnostic in buffer

    opts.desc = "Show documentation for what is under cursor"
    keymap.set("n", "K", vim.lsp.buf.hover, opts) -- show documentation for what is under cursor

    opts.desc = "Restart LSP"
    keymap.set("n", "<leader>rs", ":LspRestart<CR>", opts) -- mapping to restart lsp if necessary
  end,
})

vim.lsp.inlay_hint.enable(false)

enableInLayHints = function(param)
  vim.lsp.inlay_hint.enable(param)
end


local severity = vim.diagnostic.severity

local sevSigns = {
      [severity.ERROR] = " ",
      [severity.WARN] = " ",
      [severity.HINT] = "󰠠 ",
      [severity.INFO] = " ",
}

vim.diagnostic.config({
  signs = {
    text = sevSigns,
  },
})

local function hide_diagnostics()
  vim.diagnostic.config({   -- https://neovim.io/doc/user/diagnostic.html
    virtual_text = false,
    signs = false,
    underline = false,
  })
end

local function show_all_diagnostics()
  vim.diagnostic.config({
    virtual_text = true,
    signs =  {
      text = sevSigns,
    }
,
    underline = true,
  })
end

local function show_diagnostics()
  vim.diagnostic.config({
    signs =  {
      text = sevSigns,
    },
    underline = true,
  })
end

--Enabling or disabling lsp diagnostics
vim.keymap.set("n", "<leader>dh", hide_diagnostics)
vim.keymap.set("n", "<leader>dsa", show_all_diagnostics)
vim.keymap.set("n", "<leader>dss", show_diagnostics)

