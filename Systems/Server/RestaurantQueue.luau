-- Simulation | Seat waiting groups in the smallest free table that fits, with timeouts and early departures.
-- Register seat counts from the map once. Call seat on a low-frequency server tick. Only the assigned group may release its table.
local G = require(script.Parent.Guard)
local Seating = {}
function Seating.new(capacities)
	local sizes = table.clone(capacities)
	local tables, waiting, known, last = {}, {}, {}, 0
	local maxSize = 0
	for i, n in sizes do
		assert(G.id(i) and G.integer(n, 1, 30))
		maxSize = math.max(maxSize, n)
	end
	local service = {}
	function service:join(key, n, now, patience)
		if
			not G.id(key)
			or known[key]
			or not G.integer(n, 1, maxSize)
			or not G.number(now, last)
			or not G.number(patience, 0.01, 3600)
			or #waiting >= 128
		then
			return false
		end
		last = now
		known[key] = "waiting"
		table.insert(waiting, { key = key, n = n, expiry = now + patience })
		return true
	end
	function service:leave(key)
		if not known[key] then
			return false
		end
		for i, row in waiting do
			if row.key == key then
				table.remove(waiting, i)
				break
			end
		end
		for id, who in tables do
			if who == key then
				tables[id] = nil
				break
			end
		end
		known[key] = nil
		return true
	end
	function service:seat(now)
		if not G.number(now, last) then
			return nil
		end
		last = now
		local actions = {}
		for i = #waiting, 1, -1 do
			local g = waiting[i]
			if g.expiry <= now then
				known[g.key] = nil
				table.remove(waiting, i)
				table.insert(actions, { left = g.key })
			end
		end
		local i = 1
		while i <= #waiting do
			local g = waiting[i]
			local choice
			for id, n in sizes do
				if
					not tables[id]
					and g.n <= n
					and (not choice or n < sizes[choice] or n == sizes[choice] and id < choice)
				then
					choice = id
				end
			end
			if choice then
				known[g.key] = "seated"
				tables[choice] = g.key
				table.remove(waiting, i)
				table.insert(actions, { group = g.key, tableId = choice })
			else
				i += 1
			end
		end
		return actions
	end
	return service
end
return Seating
