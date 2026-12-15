return {
    "nvim-telescope/telescope.nvim",
    event = "VeryLazy",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-telescope/telescope-ui-select.nvim",
    },
    keys = {
        { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find file" },
        { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Search text" },
    },
    config = function()
        local telescope = require("telescope")
        local themes = require("telescope.themes")

        telescope.setup({
            defaults = {
                file_ignore_patterns = {
                    "%.local/share/nvim/lazy/",
                    "/share/nvim/runtime/",
                },
            },
            extensions = {
                ["ui-select"] = {
                    themes.get_dropdown(),
                },
            },
        })

        telescope.load_extension("ui-select")
    end,
}
