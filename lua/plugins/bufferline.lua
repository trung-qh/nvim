local function close_buffer(buf)
  buf = buf or vim.api.nvim_get_current_buf()
  if not vim.api.nvim_buf_is_valid(buf) then
    return
  end
  if vim.bo[buf].modified then
    vim.notify("Buffer has unsaved changes. Save first or use :bd!", vim.log.levels.WARN)
    return
  end

  local wins = vim.fn.win_findbuf(buf)
  if #wins > 0 then
    local listed = vim.tbl_filter(function(b)
      return b ~= buf and vim.api.nvim_buf_is_valid(b) and vim.bo[b].buflisted
    end, vim.api.nvim_list_bufs())

    local replacement
    if #listed > 0 then
      if vim.api.nvim_get_current_buf() == buf then
        vim.cmd("BufferLineCyclePrev")
        replacement = vim.api.nvim_get_current_buf()
      else
        replacement = listed[1]
      end
    else
      replacement = vim.api.nvim_create_buf(true, false)
    end

    for _, win in ipairs(wins) do
      vim.api.nvim_win_set_buf(win, replacement)
    end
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
    { "<leader>bd", function() close_buffer() end, desc = "Close buffer" },
    { "<leader>bo", "<cmd>BufferLineCloseOthers<cr>", desc = "Close other buffers" },
  },
  opts = {
    options = {
      diagnostics = "nvim_lsp",
      close_command = close_buffer,
      right_mouse_command = close_buffer,
      show_buffer_close_icons = true,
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
      close_button = { fg = "#565f89", bg = "#1f2335" },
      close_button_visible = { fg = "#a9b1d6", bg = "#1f2335" },
      close_button_selected = { fg = "#c0caf5", bg = "#292e42" },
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
