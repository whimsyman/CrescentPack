-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local p = M.new({ "a", "b" }, 10)
	assert(not p:cast(1, "x", 1, true) and p:cast(1, "a", 2, true) and p:cast(1, "b", 4, true))
	assert(p:tally() == "b" and not p:cast(2, "a", 10, true))
	p:remove(1)
	assert(p:tally() == "a")
end
