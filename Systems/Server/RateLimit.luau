-- Foundation | Token buckets for per-player remote calls with burst capacity and gradual refill.
-- Use a server clock and a separate bucket per action. Remove the player on disconnect and cap the number of action names.
local Guard = require(script.Parent.Guard)
local RateLimit = {}
function RateLimit.new(burst, perSecond)
	assert(Guard.integer(burst, 1) and Guard.number(perSecond, 0.001))
	local buckets = {}
	local api = {}
	function api:allow(key, now, cost)
		cost = cost or 1
		if not Guard.number(now) or not Guard.number(cost, 0.001, burst) then
			return false
		end
		local b = buckets[key] or { at = now, tokens = burst }
		if now < b.at then
			return false
		end
		b.tokens = math.min(burst, b.tokens + (now - b.at) * perSecond)
		b.at = now
		buckets[key] = b
		if b.tokens < cost then
			return false, (cost - b.tokens) / perSecond
		end
		b.tokens -= cost
		return true, 0
	end
	function api:forget(key)
		buckets[key] = nil
	end
	return api
end
return RateLimit
