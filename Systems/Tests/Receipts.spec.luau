-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local r = { PlayerId = 123, PurchaseId = "r-1", ProductId = 9 }
	local c = { products = { [9] = { money = { gem = 10 } } } }
	local p = M.apply({}, c, r, 123)
	assert(p.money.gem == 10)
	local again, why = M.apply(p, c, r, 123)
	assert(why == "duplicate" and again.money.gem == 10)
	assert(not M.apply({}, c, r, 345) and not M.apply({}, { products = {} }, r, 123))
end
