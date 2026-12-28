-- World | Resolve deterministic weather cycles and smooth transitions from a shared epoch.
-- Use server time and send the schedule once. Apply client lighting changes locally and reserve gameplay modifiers for the server.
local Guard = require(script.Parent.Guard)
local W = {}
function W.schedule(rows, epoch)
	local total = 0
	assert(#rows > 0)
	for _, r in rows do
		assert(Guard.number(r.duration, 1))
		total += r.duration
	end
	return function(now)
		local t = (now - epoch) % total
		for i, r in rows do
			if t < r.duration then
				local f = math.clamp(
					(t - r.duration + math.min(r.fade or 1, r.duration))
						/ math.max(0.01, math.min(r.fade or 1, r.duration)),
					0,
					1
				)
				return r.id, rows[i % #rows + 1].id, f * f * (3 - 2 * f)
			end
			t -= r.duration
		end
	end
end
return W
