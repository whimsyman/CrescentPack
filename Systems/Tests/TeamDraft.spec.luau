-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local t = M.balance({ 100, 90, 80, 70 }, 2)
	assert(t[1].total == 170 and t[2].total == 170 and #t[2].members == 2)
	assert(M.balance({ 7, 7, 7 }, 2)[1].members[1] == 1)
end
