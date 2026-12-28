-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local b = M.new({ a = true, b = true }, 0.5, 3)
	assert(b:put("a", 0) and not b:put("c", 0) and b:put("b", 0.35))
	assert(b:take({ "a", "b" }, 0.4) and not b:take({ "b" }, 0.4))
	assert(b:put("b", 0.51) and not b:take({ "b" }, 1.3))
end
