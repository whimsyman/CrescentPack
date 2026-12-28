-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local p, v = M.sample({ 0, 0, 0 }, { 4, 8, 12 }, 1, 2, 1)
	assert(p[3] == 6 and v[3] == 9 and M.phase(2.7, 2, 1) == 1)
	local u, rev = M.phase(4, 2, 1)
	assert(u == 0.5 and rev < 0 and M.phase(6, 2, 1) == 0 and not M.phase(4, 0, 1))
end
