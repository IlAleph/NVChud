local clues = require("mini.clue")
clues.setup({
    clues = {
        -- Enhance this by adding descriptions for <Leader> mapping groups
        clues.gen_clues.square_brackets(),
        clues.gen_clues.builtin_completion(),
        clues.gen_clues.g(),
        clues.gen_clues.marks(),
        clues.gen_clues.registers(),
        clues.gen_clues.windows(),
        clues.gen_clues.z(),
    },
})

local nmap_leader = function(suffix, rhs, desc)
    vim.keymap.set('n', '<Leader>' .. suffix, rhs, { desc = desc })
end
local xmap_leader = function(suffix, rhs, desc)
    vim.keymap.set('x', '<Leader>' .. suffix, rhs, { desc = desc })
end

nmap_leader('bd', '<Cmd>lua MiniBufremove.delete()<CR>', 'Delete')
nmap_leader('bw', '<Cmd>lua MiniBufremove.wipeout()<CR>', 'Wipeout')

nmap_leader('lf', '<Cmd>lua vim.lsp.buf.format()<CR>', 'Format')
xmap_leader('lf', '<Cmd>lua vim.lsp.buf.format()<CR>', 'Format')
nmap_leader('lr', '<Cmd>lua vim.lsp.buf.rename()<CR>', 'Rename')
nmap_leader('lR', '<Cmd>lua vim.lsp.buf.references()<CR>', 'References')


--which-key configuration
local wk = require("which-key")

wk.add({
    --this returns a table with the contents that which-key plugin needs to parse
    require("config.which-key-groups.keys"),

})
