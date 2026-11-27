-- ##################################################### LSP (native vim.lsp.config + mason)
--
-- Eigene JSON/YAML-Schemas hier eintragen (z.B. für deinen Linter: Questions/Views).
-- fileMatch ist relativ zum Pfad, in dem die Datei liegt (Glob-Pattern).
local my_json_schemas = {
  -- {
  --   fileMatch = { "questions/*.json" },
  --   url = "file:///abs/pfad/zu/schemas/question.schema.json",
  -- },
  -- {
  --   fileMatch = { "views/*.json" },
  --   url = "file:///abs/pfad/zu/schemas/view.schema.json",
  -- },
}

-- Für yamlls ist das Format ein Dict: url -> glob (oder glob-liste)
local my_yaml_schemas = {
  -- ["file:///abs/pfad/zu/schemas/question.schema.json"] = "questions/*.yaml",
  -- ["file:///abs/pfad/zu/schemas/view.schema.json"] = "views/*.yaml",
}

require("mason").setup()
require("mason-lspconfig").setup({
  ensure_installed = { "jsonls", "yamlls" },
})

local ok_schemastore, schemastore = pcall(require, "schemastore")
local capabilities = require("cmp_nvim_lsp").default_capabilities()

local json_schemas = ok_schemastore and schemastore.json.schemas() or {}
for _, s in ipairs(my_json_schemas) do
  table.insert(json_schemas, s)
end

local yaml_schemas = vim.tbl_extend(
  "force",
  (ok_schemastore and schemastore.yaml.schemas() or {}),
  my_yaml_schemas
)

-- nvim-lspconfig liefert die Default-Configs (command, filetypes, root_markers, ...)
-- für jsonls/yamlls automatisch, sobald das Plugin im runtimepath ist.
-- Wir überschreiben/ergänzen hier nur Capabilities + Settings.
vim.lsp.config("jsonls", {
  capabilities = capabilities,
  settings = {
    json = {
      schemas = json_schemas,
      validate = { enable = true },
    },
  },
})

vim.lsp.config("yamlls", {
  capabilities = capabilities,
  settings = {
    yaml = {
      schemaStore = { enable = false, url = "" }, -- wir nutzen schemastore.nvim statt dem eingebauten Store
      schemas = yaml_schemas,
      validate = true,
    },
  },
})

vim.lsp.enable({ "jsonls", "yamlls" })

-- ##################################################### Autocomplete (nvim-cmp)
local cmp = require("cmp")
cmp.setup({
  mapping = cmp.mapping.preset.insert({
    ["<C-space>"] = cmp.mapping.complete(),
    ["<CR>"] = cmp.mapping.confirm({ select = true }),
    ["<Tab>"] = cmp.mapping.select_next_item(),
    ["<S-Tab>"] = cmp.mapping.select_prev_item(),
  }),
  sources = cmp.config.sources({
    { name = "nvim_lsp" },
    { name = "path" },
  }, {
    { name = "buffer" },
  }),
})

-- ##################################################### LSP Keymaps
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local bufnr = args.buf
    local opts = { buffer = bufnr, silent = true }
    vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
    vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)
    vim.keymap.set("n", "]d", vim.diagnostic.goto_next, opts)
  end,
})
