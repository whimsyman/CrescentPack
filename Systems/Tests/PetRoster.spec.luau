-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local o = { a = { bonus = 0.7 }, b = { bonus = 0.5 } }
	local s, m = M.select(o, { "a", "b" }, 2, 1)
	assert(s.b and m == 2 and not M.select(o, { "a", "a" }, 2, 1) and not M.select(o, { "x" }, 2, 1))
end
