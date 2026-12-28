-- NPC | Accumulate vision and noise, investigate briefly and lose a hidden target over time.
-- Maintain a record per guard and target. Measure visibility from server raycasts and feed a bounded noise pulse once.
local Guard = require(script.Parent.Guard)
local Alert = {}
function Alert.tick(state, dt, visibility, noise)
	if not Guard.number(dt, 0, 1) or not Guard.number(visibility, 0, 1) or not Guard.number(noise, 0, 1) then
		return nil
	end
	local score = state.score or 0
	score = math.clamp(score + noise * 0.4 + dt * (if visibility == 0 then -0.22 else visibility * 0.7), 0, 1)
	local mode = "patrol"
	if score >= 1 or (state.mode == "chase" and score > 0.52) then
		mode = "chase"
	elseif score >= 0.24 or (state.mode == "search" and score > 0.1) then
		mode = "search"
	end
	return { mode = mode, score = score }, mode ~= state.mode
end
return Alert
