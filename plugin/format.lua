vim.pack.add({
    {src = "https://github.com/windwp/nvim-autopairs.git"},
    {src = "https://github.com/MunifTanjim/prettier.nvim.git"},
    {src = "https://github.com/mg979/vim-visual-multi.git"},
})



-- autopairs
require("nvim-autopairs").setup {}

-- prettier
local prettier = require("prettier")
prettier.setup({
  bin = 'prettier', -- or `'prettierd'` (v0.23.3+)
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

