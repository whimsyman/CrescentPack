-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local red, blue = M.new("red"), M.new("blue")
	assert(M.touch(red, 7, "blue") and not M.touch(red, 8, "blue"))
	assert(M.drop(red, 7, 4, 6) and not M.tick(red, 9) and M.tick(red, 10))
	assert(M.touch(red, 7, "blue") and M.score(red, blue, 7) and not M.score(red, blue, 7))
end
