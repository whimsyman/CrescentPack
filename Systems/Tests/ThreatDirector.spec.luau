-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local d = M.start(5, 1, 0.5)
	local a = d:reserve(3, 0)
	assert(a and not d:reserve(1, 1))
	assert(d:release(a) and not d:release(a))
	assert(d:status().remaining == 5 and not d:reserve(2, 0.25))
	local b = d:reserve(5, 0.5)
	assert(d:confirm(b) and not d:confirm(b))
	assert(not d:status().complete)
	assert(d:release(b) and d:status().complete)
end
