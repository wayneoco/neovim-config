-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Use 'jk' as an alternative for ESC
vim.api.nvim_set_keymap("i", "jk", "<ESC>", { noremap = true, silent = true })

-- Move selected line/block of text up
vim.api.nvim_set_keymap("v", "<S-K>", ":move '<-2<CR>gv-gv", { noremap = true, silent = true })

-- Move selected line/block of text down
vim.api.nvim_set_keymap("v", "<S-J>", ":move '>+1<CR>gv-gv", { noremap = true, silent = true })

-- Toggle a whole-file inline diff in the current buffer (like VSCode's inline diff view):
-- shade changed lines, highlight changed words, and show deleted lines as virtual lines.
Snacks.toggle
  .new({
    id = "gitsigns_inline_diff",
    name = "Inline Diff",
    get = function()
      return require("gitsigns.config").config.linehl
    end,
    set = function(state)
      local gs = require("gitsigns")
      gs.toggle_linehl(state)
      gs.toggle_word_diff(state)
      gs.toggle_deleted(state) -- deprecated upstream, but the only whole-file option
    end,
  })
  :map("<leader>ghi")
