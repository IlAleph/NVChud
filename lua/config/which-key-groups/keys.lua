local keys

keys = {

  --window group
  { "<leader>w",   group = " Windows" },
  { "<leader>wv",  desc = " Split vetically",           mode = "n" },
  { "<leader>wh",  desc = " Split horizontally",        mode = "n" },
  { "<leader>wd",  desc = " Close window",              mode = "n" },
  { "<leader>ws",  desc = " Moving windows",            mode = "n" },
  --find group
  { "<leader>f",   group = " Find" },
  --git group
  { "<leader>g",   group = " Git" },
  --snacks group
  { "<leader>s",   group = " Search-snacks" },
  --toggle snacks group
  { "<leader>u",   group = " Toggle-snacks" },
  --trouble group
  { "<leader>x",   group = " Diagnostics (trouble)" },
  --trouble group
  { "<leader>b",   group = " Buffers & Tabs" },
  --grep group
  { "<leader>G",   group = " Grep" },

  --lsp diagnositcs
  { "<leader>d",   group = " Lsp-Diagnostics",          mode = "n" },
  { "<leader>dh",  desc = " Hide Lsp-diagnostics",     mode = "n" },
  { "<leader>dss", desc = " Show diagnostic symbols ", mode = "n" },
  { "<leader>dsa", desc = " Show all diagnostics ",    mode = "n" },
  --return to snacks dashboard
  { "<leader>sZ",  desc = "Return to dashboard" }
}

return keys
