return {
  {
    "bluz71/vim-moonfly-colors",
    name = "moonfly",
    lazy = false,
    priority = 1000,
  },
  {
    "tpope/vim-vividchalk",
    name = "vividchalk",
    lazy = false,
    priority = 1000,
  },
  {
    "felipefdl/warm-burnout",
    enabled = false,
    priority = 1000,
    -- config = function(plugin)
    --   vim.opt.rtp:append(plugin.dir .. "/nvim")
    --   vim.cmd.colorscheme("warm-burnout-dark")
    -- end,
  },
  -- Synthwave '2077 (chroma.nvim)
  {
    "malick-tammal/chroma.nvim",
    lazy = false,
    priority = 1000,
    dependencies = { "jhotch/synthwave-2077.nvim" },
    opts = {
      theme = "synthwave-2077",
      persist = false,
    },
    config = function(_, opts)
      require("chroma").setup(opts)
    end,
  },
  {
    "LazyVim/LazyVim",
    opts = {
      -- just load chroma; "ch-synthwave-2077" here would break lualine at startup
      colorscheme = function()
        require("chroma")
      end,
    },
  },
}
