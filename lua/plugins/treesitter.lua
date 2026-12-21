return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ':TSUpdate',
  config = function()
    require('nvim-treesitter').install({
      'lua', 'vim', 'vimdoc', 'query', 'markdown', 'markdown_inline',
      'bash', 'json', 'python', 'javascript', 'typescript',
      'c', 'cpp', 'java', 'c_sharp',
    })

    vim.api.nvim_create_autocmd('FileType', {
      callback = function(args)
        -- Fails harmlessly for filetypes with no installed parser.
        if pcall(vim.treesitter.start, args.buf) then
          vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
      end,
    })
  end,
}
