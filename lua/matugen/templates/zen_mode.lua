return function(c, hl, opts)
	local surface_bg = c.surface
	if opts and opts.transparent then
		surface_bg = nil
	end
	hl("ZenBg", { bg = surface_bg })
end
