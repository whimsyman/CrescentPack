-- Racing | Chain controlled slides, bank after recovery and cancel points on a crash.
-- Calculate lateral and forward velocity in the car frame from validated server samples. Reset the state after teleports.
local Guard = require(script.Parent.Guard)
local Drift = {}
function Drift.new()
	return { pending = 0, time = 0, grace = 0 }
end
function Drift.step(s, forward, lateral, dt, grounded, crash)
	if
		not Guard.number(dt, 0, 0.25)
		or not Guard.number(forward, -500, 500)
		or not Guard.number(lateral, -500, 500)
	then
		return nil
	end
	if crash then
		s.pending = 0
		s.time = 0
		s.grace = 0
		return 0, "crashed"
	end
	local angle = math.deg(math.atan2(math.abs(lateral), math.max(forward, 0.01)))
	if grounded and forward >= 14 and angle >= 13 and angle <= 65 then
		s.time = math.min(5, s.time + dt)
		s.pending =
			math.min(50000, s.pending + dt * math.min(100, forward) * math.sin(math.rad(angle)) * (1 + s.time * 0.4))
		s.grace = 0.68
		return 0, "drift"
	end
	if s.pending > 0 then
		s.grace = math.max(0, s.grace - dt)
		if s.grace == 0 and grounded then
			local result = math.floor(s.pending)
			s.time = 0
			s.pending = 0
			return result, "banked"
		end
	end
	return 0, "idle"
end
return Drift
