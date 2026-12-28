-- Combat | Subdivide a projectile path under constant acceleration into short raycast segments.
-- Pass server-calculated positions, velocity and gravity as numeric triples. The optional segment callback performs the Workspace raycast and returns a hit fraction from zero to one.
local G = require(script.Parent.Guard)
local Arc = {}
local function triple(v)
	return type(v) == "table" and G.number(v[1], -1e6, 1e6) and G.number(v[2], -1e6, 1e6) and G.number(v[3], -1e6, 1e6)
end
local function sample(p, v, a, t)
	local point, speed = {}, {}
	for j = 1, 3 do
		point[j] = p[j] + t * (v[j] + 0.5 * t * a[j])
		speed[j] = v[j] + t * a[j]
	end
	return point, speed
end
function Arc.trace(p, v, a, duration, step, cast)
	if
		not triple(p)
		or not triple(v)
		or not triple(a)
		or not G.number(duration, 0.00001, 20)
		or not G.number(step, 0.00001, 0.25)
	then
		return nil, "input"
	end
	local count = math.ceil(duration / step)
	if count > 1200 then
		return nil, "budget"
	end
	local previous = table.clone(p)
	for i = 1, count do
		local t = i * duration / count
		local point, speed = sample(p, v, a, t)
		if cast then
			local f, target = cast(previous, point)
			if f ~= nil then
				if not G.number(f, 0, 1) then
					return nil, "fraction"
				end
				local u = (i - 1 + f) * duration / count
				local hit, velocity = sample(p, v, a, u)
				for j = 1, 3 do
					hit[j] = previous[j] + f * (point[j] - previous[j])
				end
				return { point = hit, velocity = velocity, elapsed = u, target = target, hit = true, segments = i }
			end
		end
		if i == count then
			return { point = point, velocity = speed, elapsed = t, hit = false, segments = count }
		end
		previous = point
	end
end
return Arc
