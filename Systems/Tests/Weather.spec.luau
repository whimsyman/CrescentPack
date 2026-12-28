-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local sample = M.schedule({ { id = "sun", duration = 10, fade = 2 }, { id = "rain", duration = 5 } }, 0)
	local a, b, f = sample(9)
	assert(a == "sun" and b == "rain" and f == 0.5)
	assert(sample(10) == "rain" and sample(15) == "sun")
end
