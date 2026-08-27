-- which-key v3 (Optionen bewusst explizit gesetzt, statt stille Defaults)
require("which-key").setup {
    ---@type false | "classic" | "modern" | "helix"
    preset = "classic",
    -- Verzögerung bis das Popup erscheint (ms); Plugin-Popups (marks, registers, ...) sofort
    delay = function(ctx)
        return ctx.plugin and 0 or 200
    end,
    -- Filter für angezeigte Mappings (true = alle anzeigen; ersetzt ignore_missing)
    filter = function(mapping)
        -- z.B. nur Mappings mit Beschreibung: return mapping.desc and mapping.desc ~= ""
        return true
    end,
    -- eigene Mappings/Gruppen, oder später via require('which-key').add()
    spec = {},
    -- Warnung anzeigen, wenn Probleme mit Mappings erkannt wurden
    notify = true,
    -- Trigger werden automatisch aus den Mappings erzeugt (ersetzt triggers = "auto" / triggers_blacklist)
    triggers = {
        { "<auto>", mode = "nxso" },
    },
    -- Popup erst nach Tastendruck zeigen (ersetzt operators); nur für x/o-Modi relevant
    defer = function(ctx)
        return ctx.mode == "V" or ctx.mode == "<C-V>"
    end,
    plugins = {
        marks = true,     -- shows a list of your marks on ' and `
        registers = true, -- shows your registers on " in NORMAL or <C-r> in INSERT mode
        spelling = {
            enabled = true,   -- show WhichKey when pressing z= to select spelling suggestions
            suggestions = 20, -- how many suggestions should be shown in the list?
        },
        -- the presets plugin adds help for a bunch of default keybindings in Neovim
        -- No actual key bindings are created
        presets = {
            operators = true,    -- adds help for operators like d, y, ...
            motions = true,      -- adds help for motions
            text_objects = true, -- help for text objects triggered after entering an operator
            windows = true,      -- default bindings on <c-w>
            nav = true,          -- misc bindings to work with windows
            z = true,            -- bindings for folds, spelling and others prefixed with z
            g = true,            -- bindings for prefixed with g
        },
    },
    -- Popup-Fenster (ersetzt window)
    win = {
        no_overlap = true, -- don't allow the popup to overlap with the cursor
        -- width = 1,
        -- height = { min = 4, max = 25 },
        -- col = 0,
        -- row = math.huge,
        border = "none",     -- none, single, double, shadow
        padding = { 1, 2 },  -- extra window padding [top/bottom, right/left]
        title = true,
        title_pos = "center",
        zindex = 1000,
        -- Additional vim.wo and vim.bo options
        bo = {},
        wo = {
            winblend = 0, -- value between 0-100 0 for fully opaque and 100 for fully transparent
        },
    },
    layout = {
        width = { min = 20 }, -- min and max width of the columns
        spacing = 3,          -- spacing between columns
    },
    -- Tasten innerhalb des Popups (ersetzt popup_mappings)
    keys = {
        scroll_down = "<c-d>", -- binding to scroll down inside the popup
        scroll_up = "<c-u>",   -- binding to scroll up inside the popup
    },
    -- Sortierung: local, order, group, alphanum, mod, manual, case
    sort = { "local", "order", "group", "alphanum", "mod" },
    expand = 0, -- expand groups when <= n mappings
    -- Label-Formatierung (ersetzt key_labels + hidden)
    replace = {
        key = {
            function(key)
                return require("which-key.view").format(key)
            end,
            -- { "<Space>", "SPC" },
        },
        desc = {
            { "<Plug>%(?(.*)%)?", "%1" },
            { "^%+", "" },
            { "<[cC]md>", "" },
            { "<[cC][rR]>", "" },
            { "<[sS]ilent>", "" },
            { "^lua%s+", "" },
            { "^call%s+", "" },
            { "^:%s*", "" },
        },
    },
    icons = {
        breadcrumb = "»", -- symbol used in the command line area that shows your active key combo
        separator = "➜", -- symbol used between a key and it's label
        group = "+",     -- symbol prepended to a group
        ellipsis = "…",
        mappings = true, -- set to false to disable all mapping icons
        rules = {},      -- eigene Icon-Regeln; false = keine Icons aus Regeln
        colors = true,   -- use the highlights from mini.icons; false = WhichKeyIcon
        -- Icons für Sondertasten: Default von which-key (siehe lua/which-key/config.lua)
    },
    show_help = true, -- show a help message in the command line for using WhichKey
    show_keys = true, -- show the currently pressed key and its label as a message in the command line
    -- disable WhichKey for certain buf types and file types (ersetzt disable.buftypes/filetypes)
    disable = {
        ft = {},
        bt = {},
    },
    debug = false, -- enable wk.log in the current directory
}
