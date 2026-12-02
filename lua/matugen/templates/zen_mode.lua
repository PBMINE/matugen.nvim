return function(c, hl, opts)
	local bg = c.surface
	if opts and opts.transparent then
		bg = nil
	end
	hl("ZenBg", { bg = bg })
end
