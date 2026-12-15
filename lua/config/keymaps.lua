vim.g.mapleader = " "

vim.keymap.set({ "n", "x" }, "x", '"_x', { desc = "Delete without copying" })
vim.keymap.set({ "n", "x" }, "d", '"_d', { desc = "Delete without copying" })

vim.keymap.set("n", "<leader><Left>", "<C-w>h", { desc = "Window left" })
vim.keymap.set("n", "<leader><Right>", "<C-w>l", { desc = "Window right" })
vim.keymap.set("n", "<leader><Up>", "<C-w>k", { desc = "Window up" })
vim.keymap.set("n", "<leader><Down>", "<C-w>j", { desc = "Window down" })
