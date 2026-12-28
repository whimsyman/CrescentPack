-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local p = M.touch({}, 1, 4)
	assert(not M.touch(p, 3, 4))
	local second = M.touch(p, 2, 4)
	local replay, unlocked = M.touch(second, 1, 4)
	assert(not unlocked and replay.stage == 2 and M.respawn(replay, { "a", "b" }) == "a")
end
