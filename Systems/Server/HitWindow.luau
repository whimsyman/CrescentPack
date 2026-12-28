-- Combat | Deduplicate hit targets inside a server-timed melee or area attack.
-- Create a window after combat validation. Feed confirmed overlaps from server geometry and cap targets per swing.
local Guard = require(script.Parent.Guard)
local Window = {}
function Window.new(opens, closes, limit)
	assert(Guard.number(opens) and Guard.number(closes, opens) and Guard.integer(limit, 1))
	local seen = {}
	local count = 0
	return function(target, now)
		if target == nil or not Guard.number(now, opens, closes) or seen[target] or count >= limit then
			return false
		end
		seen[target] = true
		count += 1
		return true
	end
end
return Window
