return {
  {
    "amansingh-afk/milli.nvim",
    lazy = false,
    dependencies = {
      "folke/snacks.nvim",
    },
  },

  {
    "folke/snacks.nvim",
    opts = function()
      local splash = require("milli").load({
        splash = "blackhole",
      })

      return {
        dashboard = {
          preset = {
            header = table.concat(splash.frames[1], "\n"),
          },
        },
      }
    end,

    config = function(_, opts)
      require("snacks").setup(opts)

      require("milli").snacks({
        splash = "blackhole",
        loop = true,
      })
    end,
  },
}
