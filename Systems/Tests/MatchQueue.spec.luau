-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local q = M.new(3)
	assert(q:join({ 1, 2 }) and not q:join({ 2 }) and not q:take(3))
	assert(q:join({ 3, 4 }) and q:join({ 5 }))
	local ids = q:take(3)
	assert(ids[3] == 5 and #q:leave(4) == 2)
end
