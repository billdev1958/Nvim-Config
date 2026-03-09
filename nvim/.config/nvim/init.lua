vim.g.mapleader = " "
vim.opt.rtp:prepend("~/.local/share/nvim/lazy/lazy.nvim")

require("lazy").setup("plugins")

vim.opt.number = true

vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, { desc = "Ver error flotante" })
