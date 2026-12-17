return {
  "stevearc/conform.nvim",
  event = { "BufWritePre" },
  cmd = { "ConformInfo" },
  opts = {
    format_on_save = {
      timeout_ms = 2000,
      lsp_format = "fallback",
    },
    formatters_by_ft = {
      c = { "clang-format" },
      cpp = { "clang-format" },
      javascript = { "prettier" },
      javascriptreact = { "prettier" },
      json = { "prettier" },
      lua = { "stylua" },
      markdown = { "prettier" },
      python = { "ruff_format" },
      rust = { "rustfmt" },
      toml = { "taplo" },
      typescript = { "prettier" },
      typescriptreact = { "prettier" },
    },
    formatters = {
      ["clang-format"] = {
        prepend_args = { "--style={ColumnLimit: 120, IndentWidth: 2}" },
      },
      prettier = {
        prepend_args = { "--print-width", "120", "--tab-width", "2" },
      },
      ruff_format = {
        prepend_args = { "--line-length", "120" },
      },
      rustfmt = {
        prepend_args = { "--config", "max_width=120" },
      },
      stylua = {
        prepend_args = { "--column-width", "120", "--indent-type", "Spaces", "--indent-width", "2" },
      },
      taplo = {
        args = { "format", "--option", "column_width=120", "--option", "indent_string=  ", "-" },
      },
    },
  },
}
