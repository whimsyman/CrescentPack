-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local b = { coin = 4 }
	assert(M.apply(b, { coin = -3, gem = 2 }).coin == 1 and b.coin == 4)
	assert(not M.apply(b, { coin = -5 }) and not M.apply(b, { coin = 0 / 0 }))
	assert(not M.apply(b, { coin = 1 }, 4) and not M.apply(b, { coin = 1.1 }))
end
