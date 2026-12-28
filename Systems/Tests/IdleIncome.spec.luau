-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local p = M.collect({}, 0, 0.6, 2, "g")
	local a = M.collect(p, 1, 0.6, 2, "g")
	local b = M.collect(a, 90, 0.6, 2, "g")
	assert(b.money.g == 1 and not M.collect(b, 1, 1, 5, "g"))
	assert(M.collect(b, 90, 1, 5, "g").money.g == 1)
end
