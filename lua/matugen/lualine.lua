local M = {}

--- Builds a lualine theme from the semantic palette. The `b` and `c`
--- sections follow the editor background, so `transparent` drops the
--- section fill while keeping the mode badge colored.
--- @param c table<string, string>
--- @param transparent boolean
--- @return table
function M.theme(c, transparent)
	local surface_container_bg = c.surface_container
	local inactive_badge_bg = c.surface_low
	if transparent then
		surface_container_bg = nil
		inactive_badge_bg = nil
	end

	local function mode(a_fg, a_bg)
		return {
			a = { fg = a_fg, bg = a_bg, gui = "bold" },
			b = { fg = c.on_surface_variant, bg = surface_container_bg },
			c = { fg = c.outline, bg = nil },
		}
	end

	return {
		normal = mode(c.on_primary, c.primary),
		insert = mode(c.on_primary, c.tertiary),
		visual = mode(c.on_primary, c.secondary),
		replace = mode(c.surface, c.error),
		command = mode(c.on_primary, c.secondary_container),
		terminal = mode(c.on_primary, c.secondary_container),
		inactive = {
			a = { fg = c.outline, bg = inactive_badge_bg, gui = "bold" },
			b = { fg = c.on_surface_variant, bg = surface_container_bg },
			c = { fg = c.outline, bg = nil },
		},
	}
end

--- Applies the lualine highlight groups directly. Lualine rebuilds its own
--- groups on `ColorScheme`, so the theme in `lua/lualine/themes/matugen.lua`
--- is what keeps these colors after a reload; this covers direct use and the
--- diagnostics groups lualine does not recreate.
--- @param c table<string, string>
--- @param hl fun(string, table)
--- @param opts? { transparent?: boolean }
function M.apply(c, hl, opts)
	local surface_container_bg = c.surface_container
	if opts and opts.transparent then
		surface_container_bg = nil
	end

	hl("lualine_a_normal", { fg = c.on_primary, bg = c.primary, bold = true })
	hl("lualine_a_insert", { fg = c.on_primary, bg = c.tertiary, bold = true })
	hl("lualine_a_visual", { fg = c.on_primary, bg = c.secondary, bold = true })
	hl("lualine_a_replace", { fg = c.surface, bg = c.error, bold = true })
	hl("lualine_a_command", { fg = c.on_primary, bg = c.secondary_container, bold = true })
	hl("lualine_a_terminal", { fg = c.on_primary, bg = c.secondary_container, bold = true })
	hl("lualine_b_normal", { fg = c.on_surface_variant, bg = surface_container_bg })
	hl("lualine_c_normal", { fg = c.outline, bg = nil })
	hl("lualine_b_diagnostics_error", { fg = c.error, bg = surface_container_bg })
	hl("lualine_b_diagnostics_warn", { fg = c.tertiary, bg = surface_container_bg })
	hl("lualine_b_diagnostics_info", { fg = c.secondary, bg = surface_container_bg })
	hl("lualine_b_diagnostics_hint", { fg = c.primary, bg = surface_container_bg })
end

return M
