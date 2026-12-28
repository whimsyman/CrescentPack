-- Tycoon | Model drops as a time-ordered queue and process each upgrader at most once.
-- Replicate visuals separately. Admit drops from server machines, process a bounded batch each tick and credit only the returned value.
local Guard = require(script.Parent.Guard)
local Belt = {}
function Belt.new(duration, capacity)
	assert(Guard.number(duration, 0.01) and Guard.integer(capacity, 1, 4096))
	local queue, lookup = {}, {}
	local id = 0
	local belt = {}
	function belt:emit(now, value)
		if #queue >= capacity or not Guard.integer(value, 0, 1000000) or not Guard.number(now, 0) then
			return nil
		end
		if #queue > 0 and now + duration < queue[#queue].due then
			return nil
		end
		id += 1
		local row = { id = id, due = now + duration, value = value, used = {} }
		table.insert(queue, row)
		lookup[id] = row
		return id
	end
	function belt:boost(key, station, multiplier)
		local row = lookup[key]
		if not row or row.used[station] or not Guard.integer(multiplier, 1, 100) or row.value * multiplier > 1e9 then
			return false
		end
		row.value *= multiplier
		row.used[station] = true
		return true
	end
	function belt:collect(now)
		local sum = 0
		local count = 0
		while count < 64 and queue[1] and queue[1].due <= now do
			local row = table.remove(queue, 1)
			lookup[row.id] = nil
			sum += row.value
			count += 1
		end
		return sum, count
	end
	return belt
end
return Belt
