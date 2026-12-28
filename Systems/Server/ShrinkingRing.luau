-- Survival | Sample a timed battle royale ring and measure damage outside its boundary.
-- Validate new centers are contained in the previous ring. Query on server ticks and drive client visuals from the same phase times.
local Guard = require(script.Parent.Guard)
local Ring = {}
function Ring.phase(a, b, start, duration)
	local distance = math.sqrt((b.x - a.x) ^ 2 + (b.z - a.z) ^ 2)
	assert(Guard.number(duration, 0.001) and b.radius >= 0 and distance + b.radius <= a.radius)
	return function(now)
		local t = math.clamp((now - start) / duration, 0, 1)
		return { x = a.x + (b.x - a.x) * t, z = a.z + (b.z - a.z) * t, radius = a.radius + (b.radius - a.radius) * t }
	end
end
function Ring.damage(circle, x, z, rate, dt)
	assert(Guard.number(rate, 0) and Guard.number(dt, 0))
	return if (x - circle.x) ^ 2 + (z - circle.z) ^ 2 > circle.radius ^ 2 then rate * dt else 0
end
return Ring
