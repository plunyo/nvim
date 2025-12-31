vim.opt.rtp:prepend(vim.fn.stdpath("data") .. "/lazy/lazy.nvim")

-- basic feel-good stuff
vim.g.mapleader = " "        -- leader key
vim.opt.number = true         -- line numbers
vim.opt.relativenumber = true -- relative numbers
vim.opt.mouse = "a"           -- mouse works
vim.opt.tabstop = 4           -- tab = 4 spaces
vim.opt.shiftwidth = 4        -- indentation
vim.opt.expandtab = true      -- spaces, not tabs
vim.opt.termguicolors = true  -- colors behave
vim.opt.clipboard = "unnamedplus" -- sys clipboard
vim.opt.list = true

vim.opt.listchars = { tab = "→ " } -- make tab visible

vim.keymap.set("n", "<leader>ff", function()
  require("telescope.builtin").find_files()
end)

vim.keymap.set("n", "<leader>e", ":NvimTreeToggle<CR>")

require("plugins")
require("lsp")
