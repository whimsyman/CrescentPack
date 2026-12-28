-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local f = M.new({ minimum = 2, countdown = 5, active = 30, results = 3 })
	assert(f:tick(0, 2) == "countdown" and f:tick(4, 1) == "waiting")
	assert(f:tick(5, 3) == "countdown" and not f:tick(9, 4) and f:tick(10, 3) == "active")
	assert(f:tick(40, 2) == "results" and f.index == 1 and f:tick(46, 2) == "waiting")
end
