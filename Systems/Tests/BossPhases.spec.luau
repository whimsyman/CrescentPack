-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local f = M.new(100, { { at = 0.75, id = "rage" }, { at = 0.3, id = "flight" } })
	assert(#f(90) == 0 and #f(25) == 2 and #f(100) == 0 and #f(20) == 0)
end
