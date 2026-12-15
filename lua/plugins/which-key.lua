return {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
        win = { border = "rounded" },
        spec = {
            { "<leader>b", group = "buffer" },
            { "<leader>f", group = "find" },
            { "<leader>g", group = "git" },
            { "<leader>l", group = "lsp" },
        },
    },
}
