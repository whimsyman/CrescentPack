-- Racing | Enforce baton order, checkpoint splits and handoffs between verified teammates.
-- Resolve both runners from Player instances. Check that both are inside the exchange area and call pass once per leg.
local Guard = require(script.Parent.Guard)
local Relay = {}
function Relay.new(order, now)
	assert(#order >= 2 and #order <= 32 and Guard.number(now, 0))
	local seen = {}
	for _, id in order do
		assert(not seen[id])
		seen[id] = true
	end
	return { order = table.clone(order), leg = 1, last = now, start = now, splits = {} }
end
function Relay.pass(s, from, to, atGate, now, minimum)
	if s.finish or not atGate or s.order[s.leg] ~= from or s.order[s.leg + 1] ~= to then
		return false
	end
	if not Guard.number(minimum, 0) or not Guard.number(now, s.last + minimum) then
		return false
	end
	table.insert(s.splits, now - s.last)
	s.leg += 1
	s.last = now
	if s.leg > #s.order then
		s.finish = now - s.start
	end
	return true, s.finish
end
return Relay
