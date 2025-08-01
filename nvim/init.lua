-- Leader key
vim.g.mapleader = " "

-- Add lazy.nvim to runtime
vim.opt.rtp:prepend("~/.config/nvim/lazy/lazy.nvim")

-- Plugin setup
require("lazy").setup({
  -- Syntax highlighting
  { "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },

  -- File finder
  { "nvim-telescope/telescope.nvim", dependencies = { "nvim-lua/plenary.nvim" } },

  -- Status line
  { "nvim-lualine/lualine.nvim", config = function()
      require("lualine").setup()
    end
  },

  -- Keybinding hints
  { "folke/which-key.nvim", config = function()
      require("which-key").setup({})
    end
  },

  -- Auto close brackets/quotes
  { "windwp/nvim-autopairs", config = function()
      require("nvim-autopairs").setup({})
    end
  },
})

-- === Keymaps ===

local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Telescope file finder (Ctrl+P like VSCode)
map("n", "<C-p>", "<cmd>Telescope find_files<CR>", { desc = "Find files (VSCode-style)" })

-- Other useful Telescope maps (via <leader>)
map("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { desc = "Find files" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", { desc = "Live grep" })

-- Reload config
map("n", "<leader>r", "<cmd>source ~/.config/nvim/init.lua<CR>", { desc = "Reload config" })

-- Open which-key menu
map("n", "<leader>wk", "<cmd>WhichKey<CR>", { desc = "WhichKey" })
