vim.keymap.set('', '<Space>', '<Nop>', { silent = true })
-- Leader key
vim.g.mapleader = " "

-- Add lazy.nvim to runtime path
vim.opt.rtp:prepend("~/.config/nvim/lazy/lazy.nvim")

require("lazy").setup({
  -- Syntax highlighting
  { "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },

  -- File finder
  { "nvim-telescope/telescope.nvim", dependencies = { "nvim-lua/plenary.nvim" } },

  -- Status line
  { "nvim-lualine/lualine.nvim", config = function() require("lualine").setup() end },

  -- Keybinding hints
  { "folke/which-key.nvim", config = function() require("which-key").setup({}) end },

  -- Auto close brackets/quotes
  { "windwp/nvim-autopairs", config = function() require("nvim-autopairs").setup({}) end },

  -- TypeScript tooling
  {
    "pmizio/typescript-tools.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "neovim/nvim-lspconfig",
      "williamboman/mason.nvim",
    },
    ft = { "typescript", "typescriptreact", "typescript.tsx", "javascript", "javascriptreact" },
    config = function()
      require("mason").setup()
      local capabilities = {}
      local ok, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
      if ok then
        capabilities = cmp_nvim_lsp.default_capabilities()
      end
      require("typescript-tools").setup({
        capabilities = capabilities,
        settings = {
          separate_diagnostic_server = true,
          publish_diagnostic_on = "insert_leave",
          expose_as_code_action = "all",
        },
      })
    end
  }
})

-- === Keymaps ===

local map = vim.keymap.set
local opts = { noremap = true, silent = true }

map("n", "<C-p>", "<cmd>Telescope find_files<CR>", { desc = "Find files (VSCode-style)" })
map("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { desc = "Find files" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", { desc = "Live grep" })
map("n", "<leader>r", "<cmd>source ~/.config/nvim/init.lua<CR>", { desc = "Reload config" })
map("n", "<leader>wk", "<cmd>WhichKey<CR>", { desc = "WhichKey" })
map("n", "<leader>e", function()
  vim.diagnostic.open_float(nil, { focusable = false })
end, { desc = "Show diagnostic message" })
