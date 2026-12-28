-- Feedback | Fit overlapping sounds and visual cues into a weighted budget with priority and safe preemption.
-- Create one budget per listener. For each accepted cue, keep the returned handle and retire the listed handles before starting playback. Release by handle so an old callback cannot remove a newer cue.
local G = require(script.Parent.Guard)
local M = {}
function M.new(limit)
	assert(G.integer(limit, 1, 4096))
	local live, used, serial, last = {}, 0, 0, 0
	local api = {}
	local function drop(key)
		local row = live[key]
		if not row then
			return false
		end
		used -= row.cost
		live[key] = nil
		return true
	end
	function api:expire(now)
		if not G.number(now, last) then
			return nil
		end
		last = now
		local ended = {}
		for key, row in live do
			if row.untilTime <= now then
				table.insert(ended, key)
			end
		end
		table.sort(ended)
		for _, key in ended do
			drop(key)
		end
		return ended
	end
	function api:admit(cost, priority, now, lifetime)
		if not G.integer(cost, 1, limit) or not G.integer(priority, 0, 255) or not G.number(lifetime, 0.001, 3600) then
			return nil, {}
		end
		local retired = self:expire(now)
		if not retired then
			return nil, {}
		end
		if used + cost > limit then
			local candidates = {}
			for id, row in live do
				if row.priority < priority then
					table.insert(candidates, id)
				end
			end
			table.sort(candidates, function(a, b)
				if live[a].priority ~= live[b].priority then
					return live[a].priority < live[b].priority
				end
				return a < b
			end)
			local need = used + cost - limit
			local n = 0
			for i, id in candidates do
				need -= live[id].cost
				if need <= 0 then
					n = i
					break
				end
			end
			-- Refuse atomically. Never drop an eligible voice on a failed request.
			if n == 0 then
				return nil, retired
			end
			for i = 1, n do
				local id = candidates[i]
				drop(id)
				table.insert(retired, id)
			end
		end
		serial += 1
		used += cost
		live[serial] = { priority = priority, cost = cost, untilTime = now + lifetime }
		return serial, retired
	end
	function api:release(handle)
		return G.integer(handle, 1) and drop(handle)
	end
	function api:used()
		return used
	end
	return api
end
return M
