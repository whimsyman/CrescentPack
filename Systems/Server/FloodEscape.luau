-- Survival | Run a rising hazard with warning, climb, pause and sudden-death phases.
-- Use a shared server epoch to animate the hazard on clients. Resolve damage against authoritative character positions.
local Guard = require(script.Parent.Guard)
local Flood = {}
function Flood.sample(t, base, stages)
	if not Guard.number(t, 0) or not Guard.number(base) then
		return nil
	end
	local y = base
	for index, stage in stages do
		assert(
			Guard.number(stage.warn, 0)
				and Guard.number(stage.climb, 0.1)
				and Guard.number(stage.stop, 0)
				and Guard.number(stage.rise, 0)
		)
		if t < stage.warn then
			return y, "warning", index, stage.warn - t
		end
		t -= stage.warn
		if t < stage.climb then
			return y + t / stage.climb * stage.rise, "rising", index, stage.climb - t
		end
		y += stage.rise
		t -= stage.climb
		if t < stage.stop then
			return y, "pause", index, stage.stop - t
		end
		t -= stage.stop
	end
	return y, "final", #stages, 0
end
return Flood
