-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local t = {}
	assert(M.touch(t, "a", 4, 1, 3) and not M.touch(t, "a", 4.5, 1, 4))
	assert(M.phase(t, "a", 4.8) == "shaking" and M.phase(t, "a", 5) == "gone")
	assert(#M.restore(t, 7.99) == 0 and M.restore(t, 8)[1] == "a" and not t.a)
end
