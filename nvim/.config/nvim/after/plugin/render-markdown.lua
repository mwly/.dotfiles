local ok, rm = pcall(require, "render-markdown")
if not ok then return end

-- vimwiki setzt bei .md-Dateien filetype=vimwiki -> markdown-Parser dafür registrieren
vim.treesitter.language.register("markdown", "vimwiki")

rm.setup({
    file_types = { "markdown", "vimwiki" },
    html = { enabled = false },
    yaml = { enabled = false },
    latex = { enabled = false },
})
