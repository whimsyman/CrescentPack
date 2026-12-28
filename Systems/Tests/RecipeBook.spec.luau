-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local lookup = M.index({ cake = { needs = { flour = 2, milk = 1 } } })
	assert(lookup({ milk = 1, flour = 2 }) == "cake" and not lookup({ milk = 1, flour = 2, egg = 1 }))
	assert(not lookup({ milk = -1 }))
end
