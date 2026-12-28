-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local m = M.build(6, 6, 3, function(a)
		return a
	end)
	local last = 0
	for _, lock in m.locks do
		assert(m.depth[lock.a] < m.depth[lock.b])
		assert(m.depth[lock.cell] >= last and m.depth[lock.cell] <= m.depth[lock.a])
		assert(m.keys[lock.cell] == lock.id)
		last = m.depth[lock.b]
	end
end
