local parsers = { "javascript", "markdown", "markdown_inline", "typescript", "c", "lua", "rust", "latex" }

require("nvim-treesitter").setup()

-- Parser installieren (Ersatz für ensure_installed + sync_install)
require("nvim-treesitter").install(parsers)

-- Highlighting aktivieren (Ersatz für highlight.enable)
vim.api.nvim_create_autocmd("FileType", {
  pattern = vim.list_extend({ "vimwiki" }, parsers),
  callback = function()
    vim.treesitter.start()
  end,
})
