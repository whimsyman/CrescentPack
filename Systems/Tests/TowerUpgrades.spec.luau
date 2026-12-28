-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local a = M.new(8, "base", 50)
	local tree = { rapid = { parent = "base", price = 20 }, frost = { parent = "base", price = 40 } }
	assert(not M.upgrade(a, 8, "rapid", tree, { Coins = 10 }))
	local b, w = M.upgrade(a, 8, "rapid", tree, { Coins = 70 })
	assert(b.paid == 70 and w.Coins == 50 and not a.seen.rapid)
	assert(not M.upgrade(b, 8, "frost", tree, w) and not M.sell(b, 9, 75, w))
	local c, r = M.sell(b, 8, 75, w)
	assert(c.sold and r.Coins == 102 and not M.sell(c, 8, 75, r))
end
