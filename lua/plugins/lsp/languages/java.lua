return {
  {
    "mfussenegger/nvim-jdtls",
    opts = function(_, opts)
      -- prevent .settings, .project, etc files from being generated in the project folder
      table.insert(opts.cmd, "--jvm-arg=-Djava.import.generatesMetadataFilesAtProjectRoot=false")
      table.insert(opts.cmd, "-Xmx4G")

      opts.settings = {
        java = {
          format = {
            enabled = true,
            comments = { enabled = false },
            tabSize = 4,
          },
        },
      }
    end,
  },
  {
    "neovim/nvim-lspconfig",
    ---@class PluginLspOpts
    opts = {
      servers = {
        lemminx = {
          init_options = {
            settings = {
              xml = {
                format = {
                  enabled = true,
                  splitAttributes = "preserve",
                  maxLineWidth = 280,
                },
              },
              xslt = {
                format = {
                  enabled = true,
                  splitAttributes = "preserve",
                  maxLineWidth = 280,
                },
              },
            },
          },
        },
      },
    },
  },


}
