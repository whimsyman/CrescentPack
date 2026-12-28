-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local s = M.new(4, 1, function()
		return 1
	end)
	assert(s.blank == 12 and not M.move(s, 13))
	local ok, won = M.move(s, 16)
	assert(ok and won and s.board[16] == 0 and s.moves == 1)
end
