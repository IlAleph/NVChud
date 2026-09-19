--configurtaion of auto session
--check: https://github.com/rmagatti/auto-session for more information
return {
    "rmagatti/auto-session",
    lazy = false,

    ---enables autocomplete for opts
    ---@module "auto-session"
    ---@type AutoSession.Config
    opts = {
        auto_restore = false,
        suppressed_dirs = { "~/", "~/Projects", "~/Downloads", "/" },
        -- log_level = 'debug',
        save_extra_data = function(_)
            local extraData = vim.g.colors_name
            return extraData
        end,
        restore_extra_data = function(_, extraData)
            vim.cmd("colorscheme ".. extraData)
        end
    },
}
