-- Combat | Consume a timed sequence of validated actions once for a combo or animation cancel.
-- Use a server clock with a fixed action vocabulary. Check movement, cooldowns and damage separately.
local Guard = require(script.Parent.Guard)
local Buffer = {}
function Buffer.new(actions, window, max)
	assert(Guard.number(window, 0.01, 5) and Guard.integer(max, 1, 64))
	local entries = {}
	local last = 0
	local function prune(now)
		while entries[1] and now - entries[1].time > window do
			table.remove(entries, 1)
		end
	end
	local api = {}
	function api:put(id, now)
		if not Guard.id(id) or not actions[id] or not Guard.number(now, last) then
			return false
		end
		prune(now)
		last = now
		if #entries >= max then
			table.remove(entries, 1)
		end
		table.insert(entries, { id = id, time = now })
		return true
	end
	function api:take(keys, now)
		if #keys == 0 or not Guard.number(now, last) then
			return false
		end
		prune(now)
		last = now
		if #keys > #entries then
			return false
		end
		local start = #entries - #keys
		for i = 1, #keys do
			if entries[start + i].id ~= keys[i] then
				return false
			end
		end
		table.clear(entries)
		return true
	end
	return api
end
return Buffer
