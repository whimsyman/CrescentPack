-- NPCs | Decay enemy aggro, remove unreachable targets and apply target-switch hysteresis.
-- Supply an eligibility predicate from the server. Avoid switching mid-swing and clear defeated targets.
local Guard = require(script.Parent.Guard)
local Threat = {}
function Threat.new(halfLife, margin)
	assert(Guard.number(halfLife, 0.001) and Guard.number(margin, 0))
	local scores = {}
	local current = nil
	local function read(row, t)
		return row.value * 0.5 ^ (math.max(0, t - row.time) / halfLife)
	end
	local api = {}
	function api:add(user, amount, t)
		if not Guard.integer(user, 1) or not Guard.number(amount, 0) or not Guard.number(t) then
			return false
		end
		local row = scores[user]
		if row and t < row.time then
			return false
		end
		scores[user] = { value = amount + (if row then read(row, t) else 0), time = t }
		return true
	end
	function api:target(t, eligible)
		local best = nil
		local top = 0
		for id, row in scores do
			local n = read(row, t)
			if n < 0.01 or not eligible(id) then
				scores[id] = nil
			elseif n > top or (n == top and id < best) then
				best = id
				top = n
			end
		end
		if current and scores[current] and read(scores[current], t) * (1 + margin) >= top then
			return current
		end
		current = best
		return best
	end
	return api
end
return Threat
