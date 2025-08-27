local cmp = require('cmp')
local lsp_zero = require('lsp-zero')

cmp.setup({
    mapping=cmp.mapping.preset.insert({
        ['<CR>'] = cmp.mapping.confirm({select = false}),

        -- Ctrl+Space to trigger completion menu
        ['<C-Space>'] = cmp.mapping.complete(),
    })
})
lsp_zero.on_attach(function(client, bufnr)
    -- see :help lsp-zero-keybindings
    -- to learn the available actions
    lsp_zero.default_keymaps({buffer = bufnr})
end)
lsp_zero.format_on_save({
  format_opts = {
    async = false,
    timeout_ms = 10000,
  },
  servers = {
    ['tsserver'] = {'javascript', 'typescript','typescriptreact', 'javascriptreact'},
    ['rust_analyzer'] = {'rust'},
    ['lua_ls'] = { 'lua'}
  }
})
-- enabling typescript ,javascript, java and lua server
require'lspconfig'.tsserver.setup{}
require'lspconfig'.jdtls.setup{cmd={'/home/ayush/Downloads/jdt/bin/jdtls'}}
require'lspconfig'.pyright.setup{}
require'lspconfig'.lua_ls.setup {
  cmd={'/home/ayush/Downloads/lua-language-server/bin/lua-language-server'},
  on_init = function(client)
    local path = client.workspace_folders[1].name
    if not vim.loop.fs_stat(path..'/.luarc.json') and not vim.loop.fs_stat(path..'/.luarc.jsonc') then
      client.config.settings = vim.tbl_deep_extend('force', client.config.settings, {
        Lua = {
          runtime = {
            -- Tell the language server which version of Lua you're using
            -- (most likely LuaJIT in the case of Neovim)
            version = 'LuaJIT'
          },
          -- Make the server aware of Neovim runtime files
          workspace = {
            checkThirdParty = false,
            library = {
              vim.env.VIMRUNTIME
              -- "${3rd}/luv/library"
              -- "${3rd}/busted/library",
            }
            -- or pull in all of 'runtimepath'. NOTE: this is a lot slower
            -- library = vim.api.nvim_get_runtime_file("", true)
          }
        }
      })

      client.notify("workspace/didChangeConfiguration", { settings = client.config.settings })
    end
    return true
  end
}
--require('lspconfig').lua_ls.setup({})
