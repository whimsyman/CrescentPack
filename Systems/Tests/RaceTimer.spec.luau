-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local r = M.start(0, 2, { 2, 4 })
	assert(not M.cross(r, 2, 5) and not M.cross(r, 1, 1))
	assert(M.cross(r, 1, 2) and M.cross(r, 2, 6) and M.cross(r, 1, 9) and M.cross(r, 2, 14))
	assert(r.finish == 14 and r.splits[2] == 8 and not M.cross(r, 1, 20))
end
