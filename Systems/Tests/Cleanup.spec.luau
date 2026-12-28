-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local group = M.new()
	local order = {}
	group:add(function()
		table.insert(order, 1)
	end)
	group:add(function()
		error("dead")
	end)
	group:add({
		Destroy = function()
			table.insert(order, 2)
		end,
	})
	assert(#group:destroy() == 1 and order[1] == 2 and #group:destroy() == 0)
	group:add(function()
		table.insert(order, 3)
	end)
	assert(order[3] == 3)
end
