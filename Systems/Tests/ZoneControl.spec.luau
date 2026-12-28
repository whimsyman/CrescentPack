-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local z = {}
	assert(M.step(z, { a = 1, b = 1 }, 5, 5) == "contested")
	assert(M.step(z, { a = 1 }, 5, 5) == "captured" and z.owner == "a")
	assert(M.step(z, { b = 2 }, 5, 5) == "neutral" and not z.owner)
end
