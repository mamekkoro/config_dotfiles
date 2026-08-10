-- Neovim configuration

vim.cmd("syntax enable")
vim.cmd("filetype plugin indent on")

vim.opt.whichwrap = "b,s,[,],<,>,~"
vim.opt.mouse = ""
vim.opt.clipboard = { "unnamed", "unnamedplus" }

-- Treat JSON files consistently even when filetype detection is unavailable.
vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
  pattern = "*.json",
  callback = function()
    vim.bo.filetype = "json"
  end,
})

-- Cocoa/Emacs-like cursor movement in Insert mode.
local insert_opts = { noremap = true, silent = true }
vim.keymap.set("i", "<C-a>", "<Home>", insert_opts)
vim.keymap.set("i", "<C-e>", "<End>", insert_opts)
vim.keymap.set("i", "<C-b>", "<Left>", insert_opts)
vim.keymap.set("i", "<C-f>", "<Right>", insert_opts)
vim.keymap.set("i", "<C-p>", "<Up>", insert_opts)
vim.keymap.set("i", "<C-n>", "<Down>", insert_opts)
vim.keymap.set("i", "<C-d>", "<Delete>", insert_opts)
vim.keymap.set("i", "<C-h>", "<BS>", insert_opts)
vim.keymap.set("i", "<C-k>", "<C-o>D", insert_opts)

-- Delete a character without overwriting the unnamed register.
vim.keymap.set("n", "x", '"_x', { noremap = true })
