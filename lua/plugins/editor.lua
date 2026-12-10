local map = vim.keymap.set

vim.pack.add {
  gh 'tpope/vim-sleuth',
  gh 'numToStr/Comment.nvim',
  gh 'stevearc/quicker.nvim',
  gh 'error311/wayfinder.nvim',
  gh 'pteroctopus/faster.nvim',
  gh 'folke/trouble.nvim',
  cb 'yorickpeterse/nvim-jump',
}

vim.keymap.set({ 'n', 'x', 'o' }, 's', require('jump').start, {})

require('quicker').setup()
require('trouble').setup {}

map('n', '<leader>xx', '<cmd>Trouble diagnostics toggle<cr>', { desc = 'Diagnostics' })
map('n', '<leader>cs', '<cmd>Trouble symbols toggle focus=false<cr>', { desc = '[S]ymbols' })
