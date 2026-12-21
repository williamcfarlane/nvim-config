return {
  'lewis6991/gitsigns.nvim',
  opts = {
    on_attach = function(bufnr)
      local gitsigns = require('gitsigns')
      local function map(keys, fn, desc)
        vim.keymap.set('n', keys, fn, { buffer = bufnr, desc = desc })
      end
      map(']h', function() gitsigns.nav_hunk('next') end, 'Next git hunk')
      map('[h', function() gitsigns.nav_hunk('prev') end, 'Previous git hunk')
      map('<leader>hp', gitsigns.preview_hunk, 'Preview hunk')
      map('<leader>hs', gitsigns.stage_hunk, 'Stage hunk')
      map('<leader>hr', gitsigns.reset_hunk, 'Reset hunk')
      map('<leader>hb', gitsigns.blame_line, 'Blame line')
    end,
  },
}
