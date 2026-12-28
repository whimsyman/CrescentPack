-- Pure Luau. Exercise fresh state and failure cases.
return function(M)
	local co = M.new({ "A", "B" }, 1, 0.5)
	local pair = { A = 8, B = 11 }
	assert(co:sample(0, pair) == 0 and co:sample(0.5, pair) == 0.5)
	assert(co:sample(1, { A = 8, B = 8 }) == 0)
	assert(co:sample(1.5, pair) == 0)
	pair.B = 10
	assert(co:sample(2, pair) == 0 and co:sample(2.5, pair) == 0.5)
	assert(co:sample(4, pair) == 0 and not co:sample(3, pair))
	assert(co:sample(4.5, pair) == 0.5)
	local p, trigger = co:sample(5, pair)
	assert(p == 1 and trigger)
	local _, repeated = co:sample(5.1, {})
	assert(not repeated)
	co:reset()
	assert(co:sample(6, pair) == 0)
	assert(not pcall(M.new, { "A", "A" }, 1, 1))
end
