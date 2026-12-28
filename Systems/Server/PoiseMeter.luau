-- Combat | Accumulate stagger, decay it after a quiet interval and allow one break per recovery window.
-- Keep a meter per actor. Feed completed, server-validated hits using monotonic combat time. The break result triggers one effect. Separate stagger duration and immunity prevent perpetual stun.
local G = require(script.Parent.Guard)
local M = {}
function M.new(threshold, quiet, decay, stun, shield)
	assert(G.number(threshold, 0.001, 1e9) and G.number(quiet, 0, 600) and G.number(decay, 0, 1e9))
	assert(G.number(stun, 0.01, 600) and G.number(shield, 0, 600))
	local amount, last, regen, stunned, immune = 0, 0, 0, 0, 0
	local api = {}
	local function advance(now)
		if not G.number(now, last, 1e12) then
			return false
		end
		amount = math.max(0, amount - math.max(0, now - math.max(last, regen)) * decay)
		last = now
		return true
	end
	function api:read(now)
		if not advance(now) then
			return nil
		end
		local phase = if now < stunned then "stunned" elseif now < immune then "shielded" else "ready"
		return phase, amount / threshold
	end
	function api:hit(now, weight)
		if not G.number(weight, 0.001, 1e9) or not advance(now) or now < immune then
			return nil
		end
		amount += weight
		regen = now + quiet
		if amount >= threshold then
			stunned = now + stun
			immune = stunned + shield
			amount = 0
			return "break", stunned
		end
		return "hit", amount / threshold
	end
	return api
end
return M
