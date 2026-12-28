-- NPC | Budget incoming enemies by cost, simultaneous slots and spawn cadence.
-- Feed a wave budget from the current difficulty. Reserve a slot before cloning an NPC, refund failed spawns and release live slots once when an enemy is removed.
local G = require(script.Parent.Guard)
local D = {}
function D.start(points, limit, gap)
	assert(G.integer(points, 1, 1e7) and G.integer(limit, 1, 500) and G.number(gap, 0, 600))
	local slots, free, at, serial, last = {}, limit, 0, 0, 0
	local director = {}
	function director:reserve(cost, now)
		if not G.integer(cost, 1, points) or free <= 0 or not G.number(now, math.max(at, last)) then
			return nil
		end
		serial += 1
		slots[serial] = { cost = cost, live = false }
		points -= cost
		free -= 1
		last = now
		at = now + gap
		return serial
	end
	function director:confirm(id)
		local s = slots[id]
		if not s or s.live then
			return false
		end
		s.live = true
		return true
	end
	function director:release(id)
		local s = slots[id]
		if not s then
			return false
		end
		if not s.live then
			points += s.cost
		end
		slots[id] = nil
		free += 1
		return true
	end
	function director:status()
		return { remaining = points, active = limit - free, complete = points == 0 and free == limit }
	end
	return director
end
return D
