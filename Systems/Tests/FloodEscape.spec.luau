-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local s = { warn = 2, climb = 4, stop = 3, rise = 12 }
	local y, phase = M.sample(4, -4, { s })
	assert(y == 2 and phase == "rising")
	local a, p, i = M.sample(9, -4, { s, s })
	assert(a == 8 and p == "warning" and i == 2)
	assert(M.sample(18, -4, { s, s }) == 20)
end
