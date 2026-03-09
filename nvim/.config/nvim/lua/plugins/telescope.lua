return {
  "nvim-telescope/telescope.nvim",
  tag = "0.1.6",
  dependencies = { "nvim-lua/plenary.nvim" },
  config = function()
    require("telescope").setup({
      defaults = {
        layout_config = {
          horizontal = { width = 0.9 },
        },
      },
    })

    -- Mapas rápidos (puedes cambiarlos)
    local keymap = vim.keymap.set
    keymap("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { desc = "Buscar archivos" })
    keymap("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", { desc = "Buscar texto en proyecto" })
    keymap("n", "<leader>fb", "<cmd>Telescope buffers<CR>",    { desc = "Buscar buffers abiertos" })
    keymap("n", "<leader>fh", "<cmd>Telescope help_tags<CR>",  { desc = "Buscar ayuda" })
    keymap("n", "<leader>fs", "<cmd>Telescope lsp_document_symbols<CR>", { desc = "Símbolos del documento (LSP)" })
  end,
}

