-- The shared module is also used by lua/lualine/themes/matugen.lua, so
-- lualine's ColorScheme refresh keeps the transparent section backgrounds.
return function(c, hl, opts)
	require("matugen.lualine").apply(c, hl, opts)
end
