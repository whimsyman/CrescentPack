-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	assert(M.rotate(8, 1) == 1 and M.rotate(5, 1) == 10)
	local ok, v, n = M.trace({ 2, 12, 0, 1 }, 2, 1, { 4 }, true)
	assert(ok and v[4] and n == 0)
	assert(not M.trace({ 2, 10, 8, 0 }, 2, 1, { 3 }, false))
	assert(not M.trace({ 3, 8, 0, 0 }, 2, 1, { 2 }, true))
end
