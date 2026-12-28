-- Progression | Advance a UTC day streak, wrap the reward cycle and recover after a missed day.
-- Use server Unix seconds. Save the day stamp and reward together so retries cannot grant the same day twice.
local Guard = require(script.Parent.Guard)
local Rewards = require(script.Parent.Rewards)
local Daily = {}
function Daily.claim(p, now, c)
	if not Guard.integer(now, 0) or #c.days == 0 then
		return nil, "schedule"
	end
	local day = math.floor(now / 86400)
	if p.day and day <= p.day then
		return nil, "already"
	end
	local streak = if p.day == day - 1 then (p.streak or 0) + 1 else 1
	local n, err = Rewards.apply(p, c.days[(streak - 1) % #c.days + 1], c)
	if not n then
		return nil, err
	end
	n.day = day
	n.streak = streak
	return n
end
return Daily
