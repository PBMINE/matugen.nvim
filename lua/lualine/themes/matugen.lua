local matugen = require("matugen")

local c = matugen.get_palette()
local transparent = matugen.opts and matugen.opts.transparent == true or false

return require("matugen.lualine").theme(c, transparent)
