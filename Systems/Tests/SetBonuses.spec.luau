-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local p = { gear = { head = "hat", body = "robe" }, bag = { hat = 1, robe = 1 } }
	local defs = {
		hat = { slot = "head", set = "ice", bonus = { hp = 3 } },
		robe = {
			slot = "body",
			set = "ice",
			bonus = { hp = 4 },
		},
	}
	local sets = { ice = { [2] = { hp = 5 } } }
	local stats, a = M.resolve(p, defs, sets)
	assert(stats.hp == 12 and a[1] == "ice/2")
	p.bag.hat = nil
	assert(M.resolve(p, defs, sets).hp == 4)
end
