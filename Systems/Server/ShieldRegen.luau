-- Combat | Absorb incoming damage and restore a shield only after an uninterrupted delay.
-- Run after mitigation and before health loss. Return overflow damage and a one-time break flag for feedback.
local Guard = require(script.Parent.Guard)
local Shield = {}
function Shield.new(cap, rate, wait, now)
	assert(
		Guard.number(cap, 1, 1e6)
			and Guard.number(rate, 0, 1e6)
			and Guard.number(wait, 0, 3600)
			and Guard.number(now, 0)
	)
	return { value = cap, max = cap, rate = rate, wait = wait, at = now, nextTick = now }
end
function Shield.step(s, now, damage)
	if not Guard.number(now, s.at) or not Guard.number(damage, 0, 1e8) then
		return nil
	end
	local before = math.min(s.max, s.value + s.rate * math.max(0, now - math.max(s.at, s.nextTick)))
	s.at = now
	if damage > 0 then
		s.nextTick = now + s.wait
	end
	s.value = math.max(0, before - damage)
	return math.max(0, damage - before), before > 0 and s.value == 0
end
return Shield
