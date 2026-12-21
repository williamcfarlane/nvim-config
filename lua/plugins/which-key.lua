return {
  'folke/which-key.nvim',
  event = 'VeryLazy',
  opts = {
    spec = {
      { '<leader>f', group = 'Find (Telescope)' },
      { '<leader>h', group = 'Git hunks' },
      { '<leader>l', group = 'LSP' },
    },
  },
}
