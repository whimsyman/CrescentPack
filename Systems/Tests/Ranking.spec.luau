-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local points = { [7] = 90, [4] = 90, [8] = 53, [19] = 0 / 0 }
	local t = M.top(points, 10, false)
	assert(#t == 3 and t[1].user == 4 and t[2].rank == 1 and t[3].rank == 3)
	assert(M.top(points, 1, true)[1].user == 8)
end
