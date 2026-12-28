-- Combat | Spend energy immediately, delay recovery and clamp regeneration to a maximum.
-- Use absolute server time and let the client animate the last confirmed value. Reject negative costs.
local Guard = require(script.Parent.Guard)
local Energy = {}
function Energy.new(cap, rate, delay, now)
	assert(Guard.number(cap, 1) and Guard.number(rate, 0) and Guard.number(delay, 0))
	local energy = { value = cap, last = now, ready = now }
	function energy:read(t)
		if not Guard.number(t, self.last) then
			return nil
		end
		self.value = math.min(cap, self.value + rate * math.max(0, t - math.max(self.ready, self.last)))
		self.last = t
		return self.value
	end
	function energy:spend(cost, t)
		if not Guard.number(cost, 0.001) or not self:read(t) or self.value < cost then
			return false
		end
		self.value -= cost
		self.ready = t + delay
		return true
	end
	return energy
end
return Energy
