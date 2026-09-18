return {
  --<leader>tp to open fkthemes
  {
    "flashcodes-themayankjha/fkthemes.nvim",
    event = "VeryLazy",
    dependencies = {
      "MunifTanjim/nui.nvim",
      "nvim-telescope/telescope.nvim",
      -- Add your themes here
      -- Tokyonight
      {
        "folke/tokyonight.nvim",
        config = function()
          require("tokyonight").setup({
            transparent = true,
            styles = {
              sidebars = "transparent",
              floats = "transparent",
            },
          })
        end,
      },

      -- Rose Pine
      { "rose-pine/neovim", name = "rose-pine" },

      {
        "rebelot/kanagawa.nvim",
        config = function()
          require("kanagawa").setup({
            compile = false, -- enable compiling the colorscheme
            undercurl = true, -- enable undercurls
            commentStyle = { italic = true },
            functionStyle = {},
            keywordStyle = { italic = true },
            statementStyle = { bold = true },
            typeStyle = {},
            transparent = true, -- do not set background color
            dimInactive = false, -- dim inactive window `:h hl-NormalNC`
            terminalColors = true, -- define vim.g.terminal_color_{0,17}
            colors = {     -- add/modify theme and palette colors
              palette = {},
              theme = { wave = {}, lotus = {}, dragon = {}, all = {} },
            },
            overrides = function(colors) -- add/modify highlights
              return {}
            end,
            theme = "wave", -- Load "wave" theme
            background = { -- map the value of 'background' option to a theme
              dark = "wave", -- try "dragon" !
              light = "lotus"
            },
          })
        end,
      },

      -- Catppuccin
      {
        "catppuccin/nvim",
        name = "catppuccin",
        priority = 1000,
        config = function()
          require("catppuccin").setup({
            flavour = "mocha",
            transparent_background = true,
          })
        end,
      },

      -- Others
      "shaunsingh/moonlight.nvim",
      "morhetz/gruvbox",
    },
    config = function()
      require("fkthemes").setup({
        themes = { "tokyonight", "catppuccin", "gruvbox", "rose-pine","kanagawa"},
        transparent_background = false,
      })
    end,
  }
}
