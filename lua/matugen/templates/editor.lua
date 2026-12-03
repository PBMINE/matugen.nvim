return function(c, hl, opts)
	local surface_bg = c.surface
	local surface_low_bg = c.surface_low
	local surface_container_bg = c.surface_container
	local surface_high_bg = c.surface_high
	if opts and opts.transparent then
		surface_bg = nil
		surface_low_bg = nil
		surface_container_bg = nil
		surface_high_bg = nil
	end

	hl("Normal", { fg = c.on_surface, bg = surface_bg })
	-- *NC rule: fg = on_surface_variant; use surface_low bg for UI/anchored, nil for window content.
	hl("NormalNC", { fg = c.on_surface_variant, bg = nil })
	hl("NormalFloat", { fg = c.on_surface, bg = c.surface_container })

	hl("FloatBorder", { fg = c.primary, bg = c.surface_container })
	hl("FloatTitle", { fg = c.primary, bg = c.surface_container, bold = true })
	hl("FloatFooter", { fg = c.outline, bg = c.surface_container })

	hl("Cursor", { fg = c.on_primary, bg = c.cursor_block })
	hl("iCursor", { fg = c.on_surface, bg = c.cursor_beam })
	hl("rCursor", { fg = c.on_surface, bg = c.cursor_underline })
	hl("oCursor", { fg = c.on_surface, bg = c.cursor_underline })
	hl("lCursor", { fg = c.on_surface, bg = c.cursor_beam })
	hl("smCursor", { fg = c.on_primary, bg = c.cursor_block })
	hl("TermCursor", { fg = c.on_primary, bg = c.cursor_block })
	hl("TermCursorNC", { fg = c.on_surface_variant, bg = c.surface_low })
	hl("CursorLine", { bg = c.surface_high })
	hl("CursorLineNr", { fg = c.primary, bold = true })
	hl("LineNr", { fg = c.outline })
	hl("SignColumn", { fg = c.outline, bg = nil })
	hl("FoldColumn", { fg = c.outline_variant, bg = nil })
	hl("Folded", { fg = c.outline, bg = c.surface_high })

	hl("Visual", { fg = c.on_primary_container, bg = c.primary_container })
	hl("VisualNOS", { fg = c.on_primary_container, bg = c.primary_container })

	hl("Search", { fg = c.on_primary, bg = c.primary })
	hl("IncSearch", { fg = c.on_primary, bg = c.primary, bold = true })
	hl("CurSearch", { fg = c.on_primary, bg = c.primary, bold = true })
	hl("Substitute", { fg = c.on_primary, bg = c.primary_container })

	hl("MatchParen", { fg = c.primary, underline = true, bold = true })

	hl("StatusLine", { fg = c.on_surface_variant, bg = surface_container_bg })
	hl("StatusLineNC", { fg = c.on_surface_variant, bg = surface_low_bg })
	hl("WinBar", { fg = c.outline, bg = nil })
	hl("WinBarNC", { fg = c.on_surface_variant, bg = nil })
	hl("WinSeparator", { fg = c.outline_variant, bg = nil })

	hl("TabLine", { fg = c.outline, bg = surface_low_bg })
	hl("TabLineSel", { fg = c.primary, bg = surface_high_bg, bold = true })
	hl("TabLineFill", { bg = surface_low_bg })

	hl("Pmenu", { fg = c.on_surface, bg = c.surface_container })
	hl("PmenuSel", { fg = c.on_primary_container, bg = c.primary_container })
	hl("PmenuSbar", { bg = c.surface_high })
	hl("PmenuThumb", { bg = c.primary_container })
	hl("PmenuBorder", { fg = c.primary, bg = c.surface_container })
	hl("PmenuExtra", { fg = c.outline, bg = c.surface_container })
	hl("PmenuExtraSel", { fg = c.on_secondary_container, bg = c.primary_container })

	hl("NonText", { fg = c.outline_variant })
	hl("SpecialKey", { fg = c.outline_variant })
	hl("Whitespace", { fg = c.outline_variant })
	hl("EndOfBuffer", { fg = c.outline_variant })

	hl("Directory", { fg = c.primary, bold = true })
	hl("Title", { fg = c.primary, bold = true })
	hl("Question", { fg = c.primary })
	hl("MoreMsg", { fg = c.primary })
	hl("ModeMsg", { fg = c.on_surface, bold = true })
	hl("MsgArea", { fg = c.on_surface_variant })
	hl("ErrorMsg", { fg = c.error })
	hl("WarningMsg", { fg = c.tertiary })

	hl("SpellBad", { undercurl = true, sp = c.error })
	hl("SpellCap", { undercurl = true, sp = c.primary })
	hl("SpellRare", { undercurl = true, sp = c.tertiary })
	hl("SpellLocal", { undercurl = true, sp = c.secondary })

	hl("QuickFixLine", { fg = c.on_primary_container, bg = c.primary_container })
	hl("qfLineNr", { fg = c.primary })
	hl("qfFileName", { fg = c.tertiary })

	hl("DiffAdd", { fg = c.git_added, bg = c.surface_high })
	hl("DiffChange", { fg = c.git_modified, bg = c.surface_high })
	hl("DiffDelete", { fg = c.git_deleted, bg = c.surface_high })
	hl("DiffText", { fg = c.on_secondary_container, bg = c.secondary_container, bold = true })

	hl("Conceal", { fg = c.outline })
	hl("ColorColumn", { bg = c.surface_high })
end
