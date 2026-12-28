-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local r = M.new(10, 0.2)
	local function ok()
		return true
	end
	assert(r:add(7, 10, 0) and r:target(0, ok) == 7)
	r:add(9, 11, 0)
	assert(r:target(0, ok) == 7 and r:target(0, function(user)
		return user ~= 7
	end) == 9)
	assert(not r:target(200, ok))
end
