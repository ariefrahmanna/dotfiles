return {
  {
    "nvim-mini/mini.ai",
    version = false,
    opts = {},
  },
  {
    "nvim-mini/mini.surround",
    version = false,
    opts = {},
  },
  {
    "nvim-mini/mini.move",
    version = false,
    opts = {},
  },
  {
    "nvim-mini/mini.icons",
    version = false,
    opts = {},
    lazy = false,
    priority = 1000,
    config = function()
      require("mini.icons").setup()
    end,
  },
  {
    "nvim-mini/mini.tabline",
    version = false,
    opts = {},
  },
  {
    "nvim-mini/mini.pairs",
    version = false,
    opts = {},
  },
}
