vim.pack.add({
    {src = "https://github.com/windwp/nvim-autopairs.git"},
    {src = "https://github.com/MunifTanjim/prettier.nvim.git"},
    {src = "https://github.com/mg979/vim-visual-multi.git"},
    {src = "https://github.com/hrsh7th/nvim-pasta.git"},
})


-- autopairs
require("nvim-autopairs").setup {}

-- prettier
local prettier = require("prettier")
prettier.setup({
  bin = 'prettierd', -- or `'prettierd'` (v0.23.3+)
  filetypes = {
    "css",
    "graphql",
    "html",

    "javascript",
    "javascriptreact",
    "json",
    "less",
    "markdown",
    "scss",
    "typescript",
    "typescriptreact",
    "yaml",
    "lua",
    "cpp",
    "c",
    "py",
  },
})

vim.keymap.set('n',"<A-F>", vim.lsp.buf.format)


-- pasta (yank history plugin)
vim.keymap.set({ 'n', 'x' }, 'p', require('pasta.mapping').p)
vim.keymap.set({ 'n', 'x' }, 'p', require('pasta.mapping').P)
-- This is the default. You can omit `setup` call if you don't want to change this. 
require('pasta').config.next_key = vim.keycode('<C-n>')
require('pasta').config.prev_key = vim.keycode('<C-p>')
require('pasta').config.indent_key = vim.keycode(',')
require('pasta').config.indent_fix = true
