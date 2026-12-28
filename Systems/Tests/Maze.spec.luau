-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local m = M.carve(9, 11, function(_, max)
		return max
	end)
	local edges = 0
	for i, links in m.links do
		assert(m.depth[i] ~= nil and m.depth[i] <= m.depth[m.exit])
		for _, j in links do
			edges += 1
			assert(table.find(m.links[j], i))
		end
	end
	assert(edges == 196)
end
