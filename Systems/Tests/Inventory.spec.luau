-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local defs = { log = { stack = 5 }, tool = { stack = 1, limit = 1 } }
	local b = { log = 5 }
	assert(not M.apply(b, { log = 1 }, defs, 1))
	assert(not M.apply(b, { tool = 2 }, defs, 8))
	assert(not M.apply(b, { gem = 1 }, defs, 2))
	local n, used = M.apply(b, { log = -5, tool = 1 }, defs, 1)
	assert(n.tool == 1 and not n.log and b.log == 5 and used == 1)
end
