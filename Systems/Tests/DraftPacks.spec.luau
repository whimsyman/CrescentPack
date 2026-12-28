-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local s = M.new({ { "a", "b" }, { "c", "d" } }, -1)
	assert(M.pick(s, 1, 1, 1) and not M.pick(s, 1, 1, 2))
	assert(M.pick(s, 1, 2, 2) and s.packs[1][1] == "c")
	assert(not M.pick(s, 1, 2, 1) and M.pick(s, 2, 1, 1) and M.pick(s, 2, 2, 1))
	assert(s.done and table.concat(s.pool[2]) == "db")
end
