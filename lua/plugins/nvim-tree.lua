return {
    "nvim-tree/nvim-tree.lua",
    version = "*",
    lazy = false,
    init = function()
        vim.g.loaded_netrw = 1
        vim.g.loaded_netrwPlugin = 1
    end,
    keys = {
        { "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "Toggle file explorer" },
    },
    opts = {
        renderer = {
            highlight_git = "name",
            icons = {
                git_placement = "after",
                glyphs = {
                    git = {
                        unstaged = "M",
                        staged = "S",
                        untracked = "U",
                        renamed = "R",
                        deleted = "D",
                        unmerged = "C",
                        ignored = "I",
                    },
                },
            },
        },
    },
}
