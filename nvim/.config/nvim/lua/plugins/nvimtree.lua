return {
  "nvim-tree/nvim-tree.lua",
  config = function()
	local function on_attach(bufnr)
	  local api = require("nvim-tree.api")

	  local function opts(desc)
	    return { desc = "nvim-tree: " .. desc, buffer = bufnr, noremap = true, silent = true, nowait = true }
	  end

	  api.config.mappings.default_on_attach(bufnr)

	  vim.keymap.set("n", "v", api.node.open.vertical, opts("Open: Vertical Split"))
	  vim.keymap.set("n", "s", api.node.open.horizontal, opts("Open: Horizontal Split"))
	end

	require("nvim-tree").setup({
	  on_attach = on_attach,

	  sync_root_with_cwd = true,
	  respect_buf_cwd = true,

	  update_focused_file = {
	    enable = true,
	    update_root = true,
	  },

	  actions = {
	    open_file = {
	      quit_on_open = true,
	    },
	  },

	  view = {
	    width = 35,
	    relativenumber = true,
	  },

	  renderer = {
	    group_empty = true,
	    icons = {
	      show = {
		file = false,
		folder = false,
		folder_arrow = false,
		git = false,
	      },
	    },
	  },

	  filters = {
	    dotfiles = false,
	  },
	})

    -- Atajo para abrir/cerrar el árbol
    vim.keymap.set("n", "<C-n>", ":NvimTreeToggle<CR>", { noremap = true, silent = true })
  end,
}

