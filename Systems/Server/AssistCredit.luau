-- Combat | Attribute assists and proportional integer shares from recent confirmed damage.
-- Record effective damage after shields and overkill. Pay once on defeat and clear state at respawn.
local Guard = require(script.Parent.Guard)
local Credit = {}
function Credit.new(window)
	assert(Guard.number(window, 0.01))
	local hits = {}
	local done = false
	local api = {}
	function api:record(id, damage, now)
		if done or not Guard.integer(id, 1) or not Guard.number(damage, 0.001) or not Guard.number(now) then
			return false
		end
		for i = #hits, 1, -1 do
			if now - hits[i].time > window then
				table.remove(hits, i)
			end
		end
		table.insert(hits, { id = id, n = damage, time = now })
		return true
	end
	function api:settle(now, amount)
		if done or not Guard.integer(amount, 0) then
			return nil
		end
		done = true
		local sums, total, best = {}, 0, nil
		for _, h in hits do
			if h.time <= now and now - h.time <= window then
				sums[h.id] = (sums[h.id] or 0) + h.n
				total += h.n
				if not best or sums[h.id] > sums[best] then
					best = h.id
				end
			end
		end
		local rest = amount
		for id, n in sums do
			sums[id] = math.floor(amount * n / total)
			rest -= sums[id]
		end
		if best then
			sums[best] += rest
		end
		return sums
	end
	return api
end
return Credit
