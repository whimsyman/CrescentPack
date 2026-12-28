-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local j = M.new({ 1, 1.1, 2 }, 0.03, 0.09)
	local grade, i = j:hit(1.08)
	assert(i == 2 and grade == "perfect" and j:hit(1.07) == "good" and not j:hit(1.07))
	assert(j:expire(2.4) == 1 and j:expire(3) == 0)
end
