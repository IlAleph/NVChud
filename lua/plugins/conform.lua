return{
	{
	 "stevearc/conform.nvim",
	  dependencies = { "mason.nvim" },
	  lazy = "lazy",
	  cmd = "ConformInfo",
	  keys = {
	    {
	      "<leader>cF",
	      function()
		require("conform").format({ formatters = { "injected" }, timeout_ms = 3000 })
	      end,
	      mode = { "n", "x" },
	      desc = "Format Injected Langs",
	    },
	  },
	},
}
