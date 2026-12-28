-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local run, map = M.new(5, 6, 2, function(a)
		return a
	end)
	assert(not run:step(0, 0) and not run:step(map.exit, 100))
	local path = { map.exit }
	while path[1] ~= 1 do
		local current = path[1]
		for _, cell in ipairs(map.links[current]) do
			if map.depth[cell] < map.depth[current] then
				table.insert(path, 1, cell)
				break
			end
		end
	end
	local s = run:view()
	for i = 2, #path do
		local last = s
		s = run:step(path[i], s.revision)
		assert(s and not run:step(path[i], last.revision))
	end
	assert(s.done and s.keys[1] and s.keys[2] and not run:step(path[#path - 1], s.revision))
end
