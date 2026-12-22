vim.g.mapleader = " "
vim.keymap.set("n", "<leader>cd", vim.cmd.Ex)
vim.keymap.set("i", "jk", "<Esc>", { desc = "Exit insert mode" })
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Half page down, centred" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Half page up, centred" })
