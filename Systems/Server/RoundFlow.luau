-- Multiplayer | Coordinate lobby, countdown, active play and results with server deadlines.
-- Pass the count of connected, loaded participants. A cancelled countdown never starts a match, and a long frame advances just one stage.
local Guard = require(script.Parent.Guard)
local Flow = {}
function Flow.new(c)
	assert(Guard.integer(c.minimum, 1))
	for _, k in { "countdown", "active", "results" } do
		assert(Guard.number(c[k], 0))
	end
	local f = { phase = "waiting", index = 0, deadline = 0 }
	function f:tick(now, ready)
		if not Guard.number(now) or not Guard.integer(ready, 0) or (self.last and now < self.last) then
			return nil
		end
		self.last = now
		local old = self.phase
		if old == "waiting" and ready >= c.minimum then
			self.phase = "countdown"
		elseif old == "countdown" then
			if ready < c.minimum then
				self.phase = "waiting"
			elseif now >= self.deadline then
				self.phase = "active"
				self.index += 1
			end
		elseif old == "active" and (ready == 0 or now >= self.deadline) then
			self.phase = "results"
		elseif old == "results" and now >= self.deadline then
			self.phase = "waiting"
		end
		if old ~= self.phase then
			self.deadline = now + (c[self.phase] or 0)
			return self.phase
		end
		return nil
	end
	return f
end
return Flow
