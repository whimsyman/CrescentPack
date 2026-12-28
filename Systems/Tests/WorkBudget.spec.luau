-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local q = M.new(2)
	assert(q:add("a", 1) and q:add("b", 2) and q:add("a", 7) and not q:add("z", 3))
	assert(q:cancel("b") and q:take(1)[1].value == 7 and #q:take(1) == 0)
	assert(q:add("b", 4) and q:take(2)[1].value == 4)
end
