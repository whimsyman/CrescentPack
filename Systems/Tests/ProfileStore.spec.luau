-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local disk = {}
	function disk:UpdateAsync(key, fn)
		local v, ids = fn(self[key])
		if v then
			assert(ids[1] == 17)
			self[key] = v
		end
		return v
	end
	local s = M.new(disk, 30)
	assert(s:open(17, "a", 100))
	assert(not s:open(17, "b", 110))
	assert(s:update(17, "a", 111, function(data)
		local d = table.clone(data)
		d.coins = 4
		return d
	end))
	assert(not s:update(17, "a", 112, function()
		return nil
	end))
	assert(s:open(17, "b", 142).data.coins == 4)
	assert(not s:close(17, "a", 144))
	assert(s:close(17, "b", 144))
	assert(s:open(17, "c", 145).revision == 1)
	function disk:UpdateAsync()
		error("offline")
	end
	local v, err = s:open(17, "c", 146)
	assert(not v and err == "unavailable")
end
