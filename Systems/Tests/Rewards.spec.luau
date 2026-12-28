-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local cfg = { items = { axe = { stack = 1 } }, slots = 1 }
	local p = { money = { coin = 8 } }
	local r = M.apply(p, { money = { coin = -7 }, items = { axe = 1 } }, cfg)
	assert(r.money.coin == 1 and r.bag.axe == 1)
	assert(not M.apply(p, { money = { coin = -7 }, items = { axe = 2 } }, cfg) and p.money.coin == 8)
end
