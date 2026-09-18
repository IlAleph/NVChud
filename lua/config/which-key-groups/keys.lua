local  keys

keys = {

    --window group 
    { "<leader>w",  group = " Windows" },
    { "<leader>wv", desc = " Split vetically",    mode = "n" },
    { "<leader>wh", desc = " Split horizontally", mode = "n" },
    { "<leader>wd", desc = " Close window",       mode = "n" },
    --find group
    {"<leader>f", group = " Find"},
    --git group
    {"<leader>g", group = " Git"},
    --grep group
    {"<leader>s", group = " Search-snacks"},
    --toggle snacks group
    {"<leader>u", group = " Toggle-snacks"},
    --trouble group
}

return keys
