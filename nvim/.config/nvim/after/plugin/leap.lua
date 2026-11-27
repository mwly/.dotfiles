-- leap.nvim -- Sprung-Motion (2-Zeichen-Suche + Label)
-- Doku: :h leap, :h leap-mappings, :h leap.visit-mappings

local leap = require("leap")

-- ######################################################### Optionen

-- Label-Vorschau nur an Wortgrenzen (Default) -- laesst den Bildschirm ruhig.
-- Umlaute als Aequivalenzklassen: `a` trifft auch `ä` usw. (deutsche Texte).
leap.opts.equivalence_classes = {
    " \t\r\n", -- fuer leap-eol: Zeilenenden / leere Zeilen treffen
    "([{",
    ")]}",
    "'\"`",
    "aä", "oö", "uü", "sß",
}

-- Labels: Defaults sind auf rechte Hand optimiert, passt.
-- Innerhalb eines Sprungs: <enter>/<backspace> = naechstes/voriges Ziel,
-- <space>/<backspace> = Label-Gruppe wechseln.

-- ######################################################### Keymaps

local map = vim.keymap.set

-- Springen
map({ "n", "x", "o" }, "s", "<Plug>(leap)", { desc = "Leap (aktuelles Fenster)" })
map("n", "S", "<Plug>(leap-from-window)", { desc = "Leap in anderes Fenster" })

-- Visit: hinspringen -- operieren -- zurueckspringen ("boomerang")
-- z.B. `ygs{leap}ap` yankt einen Absatz an beliebiger Stelle
map({ "n", "x", "o" }, "gs", "<Plug>(leap-visit)", { desc = "Leap visit" })
map({ "x", "o" }, "ar", "<Plug>(leap-visit-text-object)", { desc = "a remote textobject" })
map({ "x", "o" }, "ir", "<Plug>(leap-visit-inner-text-object)", { desc = "inner remote textobject" })

-- `yrr{leap}` yankt eine ganze Zeile aus der Ferne
map("o", "rr", function()
    return (vim.v.count == 0 and "1" or "") .. "<Plug>(leap-visit)"
end, { expr = true, desc = "remote line" })

-- Treesitter-Node per Label selektieren (`van`, `yan`, ...)
map({ "x", "o" }, "an", function()
    require("leap.treesitter").select({
        opts = require("leap.user").with_traversal_keys("n", "N"),
    })
end, { desc = "Leap treesitter node" })

-- ######################################################### Autopaste

-- Nach einem Visit-Yank / einer Visual-Selektion den Inhalt automatisch
-- an der Ausgangsposition einfuegen.
vim.api.nvim_create_autocmd("User", {
    pattern = "VisitDone",
    group = vim.api.nvim_create_augroup("LeapVisit", {}),
    callback = function(event)
        if
            (event.data.mode:match("^[vV\22]") or vim.v.operator == "y")
            and event.data.register == '"'
        then
            vim.cmd("normal! p")
        end
    end,
})
