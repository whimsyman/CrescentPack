-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local owner = { owner = 1, keys = {} }
	local a = M.grant(owner, 1, 4, "builder", 100, 5)
	assert(a and not M.can(owner, 4, "decorate", 6))
	assert(M.can(a, 4, "decorate", 6) and not M.can(a, 4, "store", 6))
	assert(not M.can(a, 4, "enter", 100))
	assert(not M.grant(a, 4, 5, "resident", 150, 7))
	assert(not M.can(M.revoke(a, 1, 4), 4, "enter", 9))
end
