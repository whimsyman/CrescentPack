-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local cfg = { base = 100, growth = 2, max = 2, currency = "gold", bonus = 0.5 }
	local p, m = M.reset({ money = { gold = 200, gem = 8 } }, cfg)
	assert(p.rank == 1 and p.money.gold == 0 and p.money.gem == 8 and m == 1.5)
	assert(not M.reset(p, cfg) and not M.cost(2, cfg))
end
