return {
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
        themes = { "tokyonight", "catppuccin", "gruvbox", "rose-pine(not tranparent)" },
        transparent_background = false,
      })
    end,
  }
}
