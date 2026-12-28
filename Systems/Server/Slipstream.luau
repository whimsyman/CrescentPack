-- Racing | Build a capped drafting bonus behind a moving vehicle, with lateral, height, speed and sight checks.
-- Compute relative position in the leading vehicle's frame. Supply a positive following distance, absolute speeds, heading dot product and a trusted clear-line test. Step a single combined bonus per car and apply it to base speed only.
local G = require(script.Parent.Guard)
local M = {}
function M.new(minGap, maxGap, halfWidth, maxBoost, chargeSeconds, decaySeconds)
	assert(G.number(minGap, 0, 250) and G.number(maxGap, minGap + 0.01, 1024) and G.number(halfWidth, 0.1, 64))
	assert(G.number(maxBoost, 0, 1) and G.number(chargeSeconds, 0.1, 60) and G.number(decaySeconds, 0.1, 60))
	local amount = 0
	local api = {}
	function api:sample(dt, gap, offset, height, speed, leadingSpeed, alignment, clear)
		if not G.number(dt, 0, 0.5) then
			return nil
		end
		local active = clear == true
			and G.number(gap, minGap, maxGap)
			and G.number(height, -halfWidth, halfWidth)
			and G.number(offset, -halfWidth, halfWidth)
			and G.number(alignment, 0.86, 1)
			and G.number(speed, 8, 4096)
			and G.number(leadingSpeed, 8, 4096)
		if active then
			local strength = (1 - 0.5 * math.abs(offset) / halfWidth) * (1 - 0.65 * (gap - minGap) / (maxGap - minGap))
			amount = math.min(1, amount + dt * strength / chargeSeconds)
		else
			amount = math.max(0, amount - dt / decaySeconds)
		end
		return 1 + amount * maxBoost, active
	end
	function api:reset()
		amount = 0
	end
	return api
end
return M
