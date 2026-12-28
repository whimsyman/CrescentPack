-- Combat | Resolve a single directional parry with startup, an active window and recovery.
-- The server samples the defender facing vector and attack origin. Consume only a valid incoming hit and send a cosmetic confirmation to both players.
local G = require(script.Parent.Guard)
local P = {}
function P.new(startup, active, recovery, arc)
	assert(G.number(startup, 0) and G.number(active, 0.001) and G.number(recovery, 0) and G.number(arc, 0, 360))
	local threshold = math.cos(math.rad(arc * 0.5))
	local opens, closes, ready, last = nil, nil, 0, 0
	local parry = {}
	function parry:begin(now)
		if not G.number(now, math.max(ready, last)) then
			return false
		end
		last = now
		opens = now + startup
		closes = opens + active
		ready = closes + recovery
		return true, opens, closes
	end
	function parry:intercept(now, faceX, faceZ, fromX, fromZ)
		if not opens or not G.number(now, last) or now < opens or now >= closes then
			return false
		end
		last = now
		if
			not G.number(faceX, -1e6, 1e6)
			or not G.number(faceZ, -1e6, 1e6)
			or not G.number(fromX, -1e6, 1e6)
			or not G.number(fromZ, -1e6, 1e6)
		then
			return false
		end
		local mag = math.sqrt((faceX ^ 2 + faceZ ^ 2) * (fromX ^ 2 + fromZ ^ 2))
		if mag <= 1e-8 or faceX * fromX + faceZ * fromZ < (threshold - 1e-9) * mag then
			return false
		end
		opens = nil
		return true
	end
	return parry
end
return P
