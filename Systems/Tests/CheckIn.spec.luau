-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local a = M.new()
	assert(a:book("inn", 1, 5, 9) and not a:book("inn", 2, 8, 12) and a:book("inn", 2, 9, 12))
	assert(not a:cancel("inn", 2, 5) and a:cancel("inn", 1, 5))
	a:expire(12)
	assert(a:book("inn", 3, 9, 13))
end
