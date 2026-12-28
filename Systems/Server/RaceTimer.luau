-- Racing | Track ordered gates, lap splits, final times and minimum section duration.
-- Supply server-clock times from validated gate crossings. Reject reversed, skipped and repeated crossings.
local Guard = require(script.Parent.Guard)
local Race = {}
function Race.start(now, laps, minimum)
	assert(Guard.number(now) and Guard.integer(laps, 1) and #minimum > 0)
	return { start = now, lapAt = now, last = now, laps = laps, gate = 1, minimum = minimum, splits = {} }
end
function Race.cross(r, gate, now)
	if r.finish or r.gate ~= gate or not Guard.number(now, r.last) or now - r.last < r.minimum[gate] then
		return false
	end
	r.last = now
	r.gate += 1
	if r.gate > #r.minimum then
		table.insert(r.splits, now - r.lapAt)
		r.lapAt = now
		r.gate = 1
		if #r.splits == r.laps then
			r.finish = now - r.start
		end
	end
	return true, r.finish
end
return Race
