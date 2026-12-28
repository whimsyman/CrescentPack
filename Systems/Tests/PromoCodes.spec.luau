-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local c = { codes = { HELLO = { opens = 3, expires = 6, reward = { money = { g = 1 } } } } }
	local p = M.claim({}, "hello", 3, c)
	assert(p.money.g == 1 and not M.claim(p, "HELLO", 4, c))
	assert(not M.claim({}, "hello", 6, c) and not M.claim({}, "hello", 1, c))
end
