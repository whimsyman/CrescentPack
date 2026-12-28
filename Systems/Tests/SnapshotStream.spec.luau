-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local prev = { open = true, lives = 3 }
	local p = M.diff(prev, { open = false, stage = 1 }, 0)
	local n, r = M.apply(prev, 0, p)
	assert(r == 1 and n.open == false and n.stage == 1 and n.lives == nil and prev.lives == 3)
	assert(not M.apply(n, r, p))
end
