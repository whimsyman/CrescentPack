-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local route = M.new({ "A", "B", "C" }, true, 0.25)
	local a, old = route:next(0)
	assert(a == "A")
	route:interrupt()
	for i, name in { "A", "B", "C", "B", "A", "B" } do
		local point, t = route:next(i)
		assert(point == name and not route:finish(old, i, true))
		assert(route:finish(t, i + 0.5, true) and not route:next(i + 0.51))
	end
end
