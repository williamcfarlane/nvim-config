return {
  'mason-org/mason-lspconfig.nvim',
  dependencies = {
    { 'mason-org/mason.nvim', opts = {} },
    'neovim/nvim-lspconfig',
  },
  config = function()
    vim.lsp.config('lua_ls', {
      settings = {
        Lua = {
          runtime = { version = 'LuaJIT' },
          workspace = { library = { vim.env.VIMRUNTIME } },
        },
      },
    })

    require('mason-lspconfig').setup({
      -- csharp-ls 0.29+ fails to install as a dotnet tool on this machine's .NET 10 SDK.
      ensure_installed = { 'lua_ls', 'csharp_ls@0.28.0' },
    })

    -- Apple's clangd (Xcode Command Line Tools) already knows where the macOS SDK headers are.
    vim.lsp.enable('clangd')
    -- Installed with Homebrew: Mason's jdtls download link is broken upstream.
    -- jdtls 1.64 itself needs Java 25+ to run, so it uses Homebrew's latest openjdk; projects can still target Java 21.
    vim.lsp.config('jdtls', {
      cmd_env = { JAVA_HOME = '/opt/homebrew/opt/openjdk/libexec/openjdk.jdk/Contents/Home' },
    })
    vim.lsp.enable('jdtls')

    vim.diagnostic.config({ virtual_text = true })

    vim.api.nvim_create_autocmd('LspAttach', {
      callback = function(args)
        local function map(keys, fn, desc)
          vim.keymap.set('n', keys, fn, { buffer = args.buf, desc = desc })
        end
        map('gd', vim.lsp.buf.definition, 'Go to definition')
        map('gD', vim.lsp.buf.declaration, 'Go to declaration')
        map('<leader>lf', vim.lsp.buf.format, 'Format file')
      end,
    })
  end,
}
