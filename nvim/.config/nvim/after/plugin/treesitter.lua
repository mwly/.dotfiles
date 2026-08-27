local parsers = { "javascript", "markdown", "typescript", "c", "lua", "rust", "latex" }

require("nvim-treesitter").setup()

-- Parser installieren (Ersatz für ensure_installed + sync_install)
require("nvim-treesitter").install(parsers)

-- Highlighting aktivieren (Ersatz für highlight.enable)
vim.api.nvim_create_autocmd("FileType", {
  pattern = parsers,
  callback = function()
    vim.treesitter.start()
  end,
})
