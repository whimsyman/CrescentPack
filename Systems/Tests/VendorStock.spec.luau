-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local def = { currency = "Gems", price = 3, interval = 60, limit = 5, perUser = 2 }
	local q = M.quote(def, nil, 119)
	local s, w = M.buy(def, q, { Gems = 8 }, 1, 1, 2, 119)
	assert(s.left == 3 and w.Gems == 2 and q.left == 5)
	assert(not M.buy(def, s, { Gems = 100 }, 1, 1, 1, 119))
	assert(not M.buy(def, s, { Gems = 100 }, 2, 1, 1, 120))
	assert(M.quote(def, s, 120).left == 5 and not M.quote(def, s, 45))
end
