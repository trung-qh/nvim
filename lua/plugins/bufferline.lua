local function close_buffer()
    local buf = vim.api.nvim_get_current_buf()
    if vim.bo[buf].modified then
        vim.notify("Buffer has unsaved changes. Save first or use :bd!", vim.log.levels.WARN)
        return
    end

    local listed = vim.tbl_filter(function(b)
        return b ~= buf and vim.api.nvim_buf_is_valid(b) and vim.bo[b].buflisted
    end, vim.api.nvim_list_bufs())

    if #listed > 0 then
        vim.cmd("BufferLineCyclePrev")
    else
        vim.cmd("enew")
    end

    local replacement = vim.api.nvim_get_current_buf()
    for _, win in ipairs(vim.fn.win_findbuf(buf)) do
        vim.api.nvim_win_set_buf(win, replacement)
    end

    vim.api.nvim_buf_delete(buf, { force = false })
end

return {
    "akinsho/bufferline.nvim",
    version = "*",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    event = "VeryLazy",
    keys = {
        { "<S-Left>", "<cmd>BufferLineCyclePrev<cr>", desc = "Previous buffer" },
        { "<S-Right>", "<cmd>BufferLineCycleNext<cr>", desc = "Next buffer" },
        { "<leader>bp", "<cmd>BufferLineTogglePin<cr>", desc = "Pin buffer" },
        { "<leader>bd", close_buffer, desc = "Close buffer" },
        { "<leader>bo", "<cmd>BufferLineCloseOthers<cr>", desc = "Close other buffers" },
    },
    opts = {
        options = {
            diagnostics = "nvim_lsp",
            show_buffer_close_icons = false,
            show_close_icon = false,
            offsets = {
                {
                    filetype = "NvimTree",
                    text = "Explorer",
                    highlight = "Directory",
                    separator = true,
                },
            },
        },
        highlights = {
            fill = { bg = "NONE" },
            offset_separator = { bg = "NONE" },
            background = { fg = "#565f89", bg = "#1f2335" },
            tab = { fg = "#565f89", bg = "#1f2335" },
            tab_selected = { fg = "#c0caf5", bg = "#292e42", bold = true },
            tab_separator = { fg = "#16161e", bg = "#1f2335" },
            tab_separator_selected = { fg = "#16161e", bg = "#292e42" },
            buffer_visible = { fg = "#a9b1d6", bg = "#1f2335" },
            buffer_selected = { fg = "#c0caf5", bg = "#292e42", bold = true, italic = false },
            separator = { fg = "#16161e", bg = "#1f2335" },
            separator_visible = { fg = "#16161e", bg = "#1f2335" },
            separator_selected = { fg = "#16161e", bg = "#292e42" },
            indicator_selected = { fg = "#7aa2f7", bg = "#292e42" },
            modified = { bg = "#1f2335" },
            modified_visible = { bg = "#1f2335" },
            modified_selected = { bg = "#292e42" },
            diagnostic = { bg = "#1f2335" },
            diagnostic_visible = { bg = "#1f2335" },
            diagnostic_selected = { bg = "#292e42" },
            hint = { bg = "#1f2335" },
            hint_visible = { bg = "#1f2335" },
            hint_selected = { bg = "#292e42" },
            hint_diagnostic = { bg = "#1f2335" },
            hint_diagnostic_visible = { bg = "#1f2335" },
            hint_diagnostic_selected = { bg = "#292e42" },
            info = { bg = "#1f2335" },
            info_visible = { bg = "#1f2335" },
            info_selected = { bg = "#292e42" },
            info_diagnostic = { bg = "#1f2335" },
            info_diagnostic_visible = { bg = "#1f2335" },
            info_diagnostic_selected = { bg = "#292e42" },
            warning = { bg = "#1f2335" },
            warning_visible = { bg = "#1f2335" },
            warning_selected = { bg = "#292e42" },
            warning_diagnostic = { bg = "#1f2335" },
            warning_diagnostic_visible = { bg = "#1f2335" },
            warning_diagnostic_selected = { bg = "#292e42" },
            error = { bg = "#1f2335" },
            error_visible = { bg = "#1f2335" },
            error_selected = { bg = "#292e42" },
            error_diagnostic = { bg = "#1f2335" },
            error_diagnostic_visible = { bg = "#1f2335" },
            error_diagnostic_selected = { bg = "#292e42" },
            duplicate = { bg = "#1f2335" },
            duplicate_visible = { bg = "#1f2335" },
            duplicate_selected = { bg = "#292e42" },
        },
    },
}
