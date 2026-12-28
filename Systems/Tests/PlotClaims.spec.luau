-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local p = M.new({ "east", "west" })
	assert(p:claim(1, "west") == "west" and not p:claim(2, "west"))
	assert(p:claim(1) == "west" and p:claim(2) == "east" and not p:claim(3))
	assert(p:release(1) == "west" and p:claim(3) == "west")
end
