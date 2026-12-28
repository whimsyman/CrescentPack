-- Exploration | Frame a visible target and score a wildlife photograph using field of view, distance, size and composition.
-- Feed a trusted camera-space XYZ target with positive depth, bounding radius and unobstructed visibility from a server ray test. Verify viewpoint and look direction against the player separately. Score is independent of screen resolution.
local G = require(script.Parent.Guard)
local M = {}
function M.new(verticalFov, aspect, minRange, maxRange, ideal)
	assert(G.number(verticalFov, 15, 110) and G.number(aspect, 0.3, 4))
	assert(G.number(minRange, 0, 1000) and G.number(maxRange, minRange + 0.1, 6000) and G.number(ideal, 0.05, 0.9))
	local slope = math.tan(math.rad(verticalFov) / 2)
	local function test(x, y, z, radius, clear)
		if
			clear ~= true
			or not G.number(x, -6000, 6000)
			or not G.number(y, -6000, 6000)
			or not G.number(z, 0.01, maxRange)
			or not G.number(radius, 0.001, 500)
		then
			return nil
		end
		local distance = math.sqrt(x * x + y * y + z * z)
		if z <= radius or distance < minRange or distance > maxRange then
			return nil
		end
		local function inside(v, k)
			-- Perpendicular distance from the sphere center to either side plane.
			return (z * k - math.abs(v)) >= radius * math.sqrt(1 + k * k)
		end
		if not inside(x, slope * aspect) or not inside(y, slope) then
			return nil
		end
		local u = x / (z * slope * aspect)
		local v = y / (z * slope)
		local size = radius / (z * slope)
		local focus = 1 - math.min(1, math.sqrt(u * u + v * v))
		local fit = math.min(size / ideal, ideal / size)
		return math.floor(100 * (0.38 * focus + 0.62 * fit) + 0.5),
			{ x = 0.5 + u * 0.5, y = 0.5 - v * 0.5, height = size }
	end
	return test
end
return M
