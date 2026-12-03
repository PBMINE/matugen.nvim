return function(c, hl, opts)
	local surface_low_bg = c.surface_low
	local surface_container_bg = c.surface_container
	local surface_high_bg = c.surface_high
	if opts and opts.transparent then
		surface_low_bg = nil
		surface_container_bg = nil
		surface_high_bg = nil
	end

	hl("BufferLineBackground", { fg = c.outline, bg = surface_low_bg })
	hl("BufferLineFill", { bg = surface_low_bg })
	hl("BufferLineBufferSelected", { fg = c.on_surface, bg = surface_high_bg, bold = true })
	hl("BufferLineBufferVisible", { fg = c.on_surface_variant, bg = surface_container_bg })
	hl("BufferLineModified", { fg = c.tertiary_fixed_dim, bg = surface_low_bg })
	hl("BufferLineModifiedSelected", { fg = c.tertiary_fixed_dim, bg = surface_high_bg })
	hl("BufferLineModifiedVisible", { fg = c.tertiary_fixed_dim, bg = surface_container_bg })
	hl("BufferLineIndicatorSelected", { fg = c.primary, bg = surface_high_bg })
	hl("BufferLineSeparator", { fg = c.outline_variant, bg = surface_low_bg })
	hl("BufferLineSeparatorSelected", { fg = c.outline_variant, bg = surface_high_bg })
	hl("BufferLineTab", { fg = c.outline, bg = surface_low_bg })
	hl("BufferLineTabSelected", { fg = c.primary, bg = surface_high_bg, bold = true })
	hl("BufferLineTabSeparator", { fg = c.outline_variant, bg = surface_low_bg })
	hl("BufferLineTabSeparatorSelected", { fg = c.primary, bg = surface_high_bg })
	hl("BufferLineCloseButton", { fg = c.outline, bg = surface_low_bg })
	hl("BufferLineCloseButtonSelected", { fg = c.error, bg = surface_high_bg })
	hl("BufferLineError", { fg = c.error, bg = surface_low_bg })
	hl("BufferLineErrorSelected", { fg = c.error, bg = surface_high_bg, bold = true })
	hl("BufferLineWarning", { fg = c.tertiary, bg = surface_low_bg })
	hl("BufferLineWarningSelected", { fg = c.tertiary, bg = surface_high_bg, bold = true })
	hl("BufferLineInfo", { fg = c.secondary, bg = surface_low_bg })
	hl("BufferLineInfoSelected", { fg = c.secondary, bg = surface_high_bg, bold = true })
	hl("BufferLineHint", { fg = c.primary, bg = surface_low_bg })
	hl("BufferLineHintSelected", { fg = c.primary, bg = surface_high_bg, bold = true })
	hl("BufferLineDiagnostic", { fg = c.outline, bg = surface_low_bg })
	hl("BufferLineDiagnosticSelected", { fg = c.outline, bg = surface_high_bg })
	hl("BufferLineNumbers", { fg = c.outline, bg = surface_low_bg })
	hl("BufferLineNumbersSelected", { fg = c.primary, bg = surface_high_bg, bold = true })
	hl("BufferLinePick", { fg = c.error, bg = surface_low_bg, bold = true })
	hl("BufferLinePickSelected", { fg = c.error, bg = surface_high_bg, bold = true })
	hl("BufferLineGroupSeparator", { fg = c.outline_variant, bg = surface_low_bg })
	hl("BufferLineGroupLabel", { fg = c.primary, bg = surface_container_bg })
	hl("BufferLineOffsetSeparator", { fg = c.outline_variant, bg = surface_low_bg })
	hl("BufferLineTruncMarker", { fg = c.outline, bg = surface_low_bg })
end
