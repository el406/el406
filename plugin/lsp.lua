
vim.pack.add({{src = "https://github.com/VonHeikemen/lsp-zero.nvim.git"}})
-- lsp support
vim.pack.add({{src = "https://github.com/neovim/nvim-lspconfig.git"},
{src = "https://github.com/mason-org/mason.nvim"},
{src = "https://github.com/mason-org/mason-lspconfig.nvim"}})

-- autocmp
vim.pack.add({{src = "https://github.com/hrsh7th/nvim-cmp.git"}, 
{src = "https://github.com/hrsh7th/cmp-buffer.git"}, {src = "https://github.com/hrsh7th/cmp-path.git"},
{src = "https://github.com/saadparwaiz1/cmp_luasnip.git"}, {src = "https://github.com/hrsh7th/cmp-nvim-lsp.git"}, {src="https://github.com/hrsh7th/cmp-nvim-lua.git"}})

-- snippets
vim.pack.add({{src = "https://github.com/L3MON4D3/LuaSnip.git"},{src = "https://github.com/rafamadriz/friendly-snippets.git"}})


-- esp32 specific
vim.pack.add({{src = "https://github.com/Aietes/esp32.nvim.git"}})


-- uiua 
vim.pack.add({{src = "https://github.com/Apeiros-46B/uiua.vim.git"}})

-- FreeFEM
vim.pack.add({{src = "https://github.com/FreeFem/FreeFem-parser-vim.git"}})




---
-- LSP configuration
---
local lsp_zero = require('lsp-zero')

local lsp_attach = function(client, bufnr)
  local opts = {buffer = bufnr}

  vim.keymap.set('n', 'K', '<cmd>lua vim.lsp.buf.hover()<cr>', opts)
  vim.keymap.set('n', 'gd', '<cmd>lua vim.lsp.buf.definition()<cr>', opts)
  vim.keymap.set('n', 'gD', '<cmd>lua vim.lsp.buf.declaration()<cr>', opts)
  vim.keymap.set('n', 'gi', '<cmd>lua vim.lsp.buf.implementation()<cr>', opts)
  vim.keymap.set('n', 'go', '<cmd>lua vim.lsp.buf.type_definition()<cr>', opts)
  vim.keymap.set('n', 'gr', '<cmd>lua vim.lsp.buf.references()<cr>', opts)
  vim.keymap.set('n', 'gs', '<cmd>lua vim.lsp.buf.signature_help()<cr>', opts)
  vim.keymap.set('n', '<F2>', '<cmd>lua vim.lsp.buf.rename()<cr>', opts)
  vim.keymap.set({'n', 'x'}, '<F3>', '<cmd>lua vim.lsp.buf.format({async = true})<cr>', opts)
  vim.keymap.set('n', '<F4>', '<cmd>lua vim.lsp.buf.code_action()<cr>', opts)
end




-- lsp and cmp setup

lsp_zero.extend_lspconfig({
  sign_text = false,
  lsp_attach = lsp_attach,
  capabilities = require('cmp_nvim_lsp').default_capabilities(),


  vim.keymap.set('n', '<leader>ee', function()
    vim.diagnostic.open_float(nil, {
      focus = true,
      scope = "buffer",
      border = "single",
      source = "always",
      severity_sort = true,
    })
  end, opts)
})

vim.keymap.set('n', '<leader>EE', vim.diagnostic.setqflist, opts)

require'lspconfig'.pyright.setup{}

require'lspconfig'.clangd.setup{
cmd = {'clangd', '--background-index', '--clang-tidy', '--log=verbose'},
}



--local my_arduino_fqbn = {
--    ["/home/spade/codestuff/projects/arduino"] = "arduino:avr:nano",
--    ["/home/spade/codestuff/projects/esp32"] = "esp32:esp32:esp32",
--}
--

require'lspconfig'.arduino_language_server.setup {
        cmd = {
            "arduino-language-server",
            "-clangd", 'usr/bin/clangd',
            "-cli","/home/spade/snap/bin/arduino-cli",
            "-cli-config","/home/spade/snap/arduino-cli/current/.arduino15/arduino-cli.yaml",
            "-fqbn","arduino:avr:nano"}
}


---
-- Autocompletion setup
---
local cmp = require('cmp')

cmp.setup({
  sources = {
    {name = 'nvim_lsp'},
  },
    mapping = cmp.mapping.preset.insert({
    -- Navigate between completion items
    ['<C-p>'] = cmp.mapping.select_prev_item({behavior = 'select'}),
    ['<C-n>'] = cmp.mapping.select_next_item({behavior = 'select'}),
    -- `Enter` key to confirm completion
    ['<CR>'] = cmp.mapping.confirm({select = false}),
    -- Ctrl+Space to trigger completion menu
    ['<C-Space>'] = cmp.mapping.complete(),
    -- Scroll up and down in the completion documentation
    ['<C-u>'] = cmp.mapping.scroll_docs(-4),
    ['<C-d>'] = cmp.mapping.scroll_docs(4),
  }),

  snippet = {
    expand = function(args)
      -- You need Neovim v0.10 to use vim.snippet
      vim.snippet.expand(args.body)
    end,
  }
}) 


