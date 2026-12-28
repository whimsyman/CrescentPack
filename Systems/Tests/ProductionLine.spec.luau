-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local recipe = { duration = 5, needs = 2, yields = 3, space = 8 }
	local a = { input = 8, output = 0, last = 0, progress = 0 }
	local b, n = M.step(a, recipe, 8, true)
	assert(n == 1 and b.progress == 3 and a.input == 8)
	local c, k = M.step(b, recipe, 40, true)
	assert(k == 1 and c.output == 6 and c.progress == 0)
	local d = M.step(c, recipe, 50, true)
	assert(d.progress == 0 and d.input == 4)
	assert(not M.step(d, recipe, 20, true))
end
