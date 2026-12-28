-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local calls = 0
	local routes = {
		jump = {
			keys = { high = true },
			validate = function(p)
				return type(p.high) == "boolean"
			end,
			run = function(_, p)
				calls += 1
				return p.high
			end,
		},
	}
	local r = M.new(routes, 4, 1)
	local a = { name = "jump", sequence = 1, body = { high = true } }
	assert(r:receive(17, 0, a) and not r:receive(17, 0, a) and calls == 1)
	a.sequence = 2
	a.body.extra = 0
	assert(not r:receive(17, 0, a))
	r:leave(17)
	a.sequence = 1
	a.body.extra = nil
	assert(r:receive(17, 0, a))
end
