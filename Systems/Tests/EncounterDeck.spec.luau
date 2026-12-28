-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local defs = { { id = "boss", cost = 5, weight = 10, cap = 1 }, { id = "imp", cost = 2, weight = 1 } }
	local wave, r = M.roll(defs, 12, 40, function()
		return 1
	end)
	assert(#wave == 4 and r == 1 and wave[1] == "boss" and wave[2] == "imp")
	assert(#M.roll(defs, 1, 8, function()
		return 1
	end) == 0)
end
