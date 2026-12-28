-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local grid = M.new(8)
	assert(grid:move("a", -1, 0) and grid:move("b", 1, 1))
	assert(table.concat(grid:query(0, 0, 2)) == "ab")
	grid:move("a", 64, -40)
	assert(grid:query(0, 0, 1.5)[1] == "b")
	assert(grid:remove("b") and #grid:query(0, 0, 4) == 0 and not grid:query(0, 0, 1e7))
end
