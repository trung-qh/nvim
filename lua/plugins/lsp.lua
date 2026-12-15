return {
    {
        "folke/lazydev.nvim",
        ft = "lua",
        opts = {
            library = {
                { path = "${3rd}/luv/library", words = { "vim%.uv" } },
            },
        },
    },
    {
        "mason-org/mason.nvim",
        cmd = "Mason",
        opts = {
            ui = { border = "rounded" },
        },
    },
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            "mason-org/mason.nvim",
            "mason-org/mason-lspconfig.nvim",
            "saghen/blink.cmp",
        },
        config = function()
            vim.lsp.config("*", {
                capabilities = require("blink.cmp").get_lsp_capabilities(),
            })

            require("mason-lspconfig").setup({
                ensure_installed = {
                    "lua_ls",
                    "ts_ls",
                    "pyright",
                    "rust_analyzer",
                    "clangd",
                    "marksman",
                    "jsonls",
                    "taplo",
                },
            })

            -- jdtls is installed via Homebrew (`brew install jdtls`) since Eclipse
            -- periodically purges the snapshot URL that Mason's registry points to.
            vim.lsp.enable("jdtls")

            vim.diagnostic.config({
                severity_sort = true,
                virtual_text = false,
            })

            vim.api.nvim_create_autocmd("LspAttach", {
                group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
                callback = function(ev)
                    local map = function(mode, lhs, rhs, desc)
                        vim.keymap.set(mode, lhs, rhs, { buffer = ev.buf, desc = desc })
                    end

                    map("n", "gd", "<cmd>Telescope lsp_definitions<cr>", "Go to definition")
                    map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
                    map("n", "grr", "<cmd>Telescope lsp_references<cr>", "References")
                    map("n", "gri", "<cmd>Telescope lsp_implementations<cr>", "Implementations")
                    map("n", "grt", "<cmd>Telescope lsp_type_definitions<cr>", "Type definitions")
                    map("n", "gO", "<cmd>Telescope lsp_document_symbols<cr>", "Document symbols")

                    map("n", "<leader>ld", "<cmd>Telescope lsp_definitions<cr>", "Go to definition")
                    map("n", "<leader>lr", "<cmd>Telescope lsp_references<cr>", "References")
                    map("n", "<leader>li", "<cmd>Telescope lsp_implementations<cr>", "Implementations")
                    map("n", "<leader>lt", "<cmd>Telescope lsp_type_definitions<cr>", "Type definitions")
                    map("n", "<leader>ls", "<cmd>Telescope lsp_document_symbols<cr>", "Document symbols")
                    map("n", "<leader>lw", function()
                        local conf = require("telescope.config").values
                        local make_entry = require("telescope.make_entry")
                        local default_maker = make_entry.gen_from_lsp_symbols({})
                        require("telescope.builtin").lsp_dynamic_workspace_symbols({
                            entry_maker = function(entry)
                                for _, patt in ipairs(conf.file_ignore_patterns or {}) do
                                    if entry.filename and string.match(entry.filename, patt) then
                                        return nil
                                    end
                                end
                                return default_maker(entry)
                            end,
                        })
                    end, "Workspace symbols")
                    map("n", "<leader>ln", vim.lsp.buf.rename, "Rename symbol")
                    map({ "n", "v" }, "<leader>la", vim.lsp.buf.code_action, "Code action")
                    map("n", "<leader>lf", function()
                        vim.lsp.buf.format({ async = true })
                    end, "Format buffer")
                    map("n", "<leader>le", vim.diagnostic.open_float, "Line diagnostics")
                    map("n", "<leader>lq", "<cmd>Telescope diagnostics<cr>", "Workspace diagnostics")
                end,
            })
        end,
    },
}
