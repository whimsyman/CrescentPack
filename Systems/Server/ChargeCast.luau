-- Combat | Track hold-to-charge actions with minimum windup, full power and timeout.
-- Issue a cast ID on the server at begin. Resolve cooldown, resource spend and hit tests when release succeeds.
local Guard = require(script.Parent.Guard)
local Cast = {}
function Cast.begin(s, id, now, minimum, full, timeout)
	if
		not Guard.id(id)
		or not Guard.number(now, 0)
		or not Guard.number(minimum, 0)
		or not Guard.number(full, minimum + 0.01)
		or not Guard.number(timeout, full, 120)
	then
		return false
	end
	if s.id and s.start + s.timeout >= now then
		return false
	end
	s.id = id
	s.start = now
	s.minimum = minimum
	s.full = full
	s.timeout = timeout
	return true
end
function Cast.release(s, id, t)
	if not s.id or id ~= s.id or not Guard.number(t, s.start) then
		return nil, "stale"
	end
	s.id = nil
	local delta = t - s.start
	if delta < s.minimum then
		return nil, "early"
	end
	if delta > s.timeout then
		return nil, "expired"
	end
	return math.clamp((delta - s.minimum) / (s.full - s.minimum), 0, 1)
end
return Cast
