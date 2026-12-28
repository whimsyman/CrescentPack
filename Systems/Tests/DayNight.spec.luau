-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	assert(M.read(0, 0, 120, 0).night and M.read(60, 0, 120, 0).light == 1)
	assert(M.read(90, 0, 120, 6).day == 1 and not pcall(M.read, 0, 0, 0, 1))
end
