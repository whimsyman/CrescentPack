-- Foundation | Schedule bounded batches of background work with deduplication and cancellation.
-- Keep one queue per workload. Drain by item count, measure frame time independently and put deferred work back explicitly.
local Guard = require(script.Parent.Guard)
local Queue = {}
function Queue.new(cap)
	assert(Guard.integer(cap, 1, 65536))
	local head, tail = 1, 0
	local list, lookup = {}, {}
	local api = {}
	function api:add(key, value)
		if not Guard.id(key) or value == nil then
			return false
		end
		if lookup[key] then
			lookup[key].value = value
			return true
		end
		if tail - head + 1 >= cap then
			return false
		end
		tail += 1
		list[tail] = { key = key, value = value }
		lookup[key] = list[tail]
		return true
	end
	function api:cancel(key)
		if not lookup[key] then
			return false
		end
		lookup[key].cancelled = true
		lookup[key] = nil
		return true
	end
	function api:take(n)
		if not Guard.integer(n, 1, cap) then
			return nil
		end
		local out = {}
		for _ = 1, math.min(n, tail - head + 1) do
			local item = list[head]
			list[head] = nil
			head += 1
			if not item.cancelled then
				lookup[item.key] = nil
				table.insert(out, item)
			end
		end
		if head > tail then
			head = 1
			tail = 0
		end
		return out
	end
	return api
end
return Queue
