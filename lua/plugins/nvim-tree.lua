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
    update_focused_file = {
      enable = true,
    },
    renderer = {
      highlight_git = "name",
      highlight_opened_files = "name",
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
  config = function(_, opts)
    require("nvim-tree").setup(opts)

    -- Automatically open nvim-tree on startup (keep cursor in file if a file was opened)
    vim.api.nvim_create_autocmd("VimEnter", {
      group = vim.api.nvim_create_augroup("NvimTreeAutoOpen", { clear = true }),
      callback = function(data)
        local is_dir = vim.fn.isdirectory(data.file) == 1
        local is_empty = data.file == "" and vim.bo[data.buf].buftype == ""
        if is_dir then
          vim.cmd.cd(data.file)
        end
        require("nvim-tree.api").tree.toggle({ focus = is_dir or is_empty, find_file = true })
      end,
    })
  end,
}
