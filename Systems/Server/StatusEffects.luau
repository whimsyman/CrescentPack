-- Combat | Stack and refresh timed effects with capped stacks, expiry and periodic ticks.
-- Integrate resulting tick counts into server damage. The expiry boundary is exclusive and no per-effect coroutine is needed.
local Guard = require(script.Parent.Guard)
local S = {}
function S.add(list, key, now, definition)
	assert(
		Guard.number(definition.duration, 0.01)
			and Guard.number(definition.period, 0.001)
			and Guard.integer(definition.max, 1)
	)
	local old = list[key]
	local active = old and old.expires > now
	list[key] = {
		stacks = if active then math.min(definition.max, old.stacks + 1) else 1,
		expires = now + definition.duration,
		next = if active then old.next else now + definition.period,
		period = definition.period,
	}
end
function S.step(list, now)
	local due = {}
	for key, item in list do
		local n = math.max(0, math.floor((now - item.next) / item.period) + 1)
		n = math.min(n, math.max(0, math.ceil((item.expires - item.next) / item.period)))
		if n > 0 then
			due[key] = n * item.stacks
			item.next += n * item.period
		end
		if now >= item.expires then
			list[key] = nil
		end
	end
	return due
end
return S
