return {
  "stevearc/conform.nvim",
  cmd = { "ConformInfo" },
  keys = {
    {
      "<leader>cf",
      function()
        require("conform").format({ async = true })
      end,
      mode = { "n", "v" },
      desc = "Format buffer or selection",
    },
  },
  opts = {
    formatters = {
      stylua = {
        prepend_args = { "--indent-type", "Spaces", "--indent-width", "2" },
      },
      shfmt = {
        prepend_args = { "-i", "2" },
      },
      prettier = {
        prepend_args = { "--tab-width", "2" },
      },
    },
    formatters_by_ft = {
      -- Core & scripting
      lua = { "stylua" },
      python = { "ruff_format" },
      sh = { "shfmt" },
      bash = { "shfmt" },
      zsh = { "shfmt" },
      go = { "gofmt", "goimports" },

      -- Cloud & DevOps / IaC
      terraform = { "terraform_fmt" },
      hcl = { "hcl" },
      yaml = { "prettier" },
      toml = { "taplo" },
      dockerfile = { "dockerfmt" },
      json = { "prettier" },
      jsonc = { "prettier" },
      xml = { "xmlformat" },
      javascript = { "prettier" },
      typescript = { "prettier" },
      markdown = { "prettier" },
      sql = { "sqlfluff" },
    },
    default_format_opts = {
      lsp_format = "fallback",
    },
  },
}
