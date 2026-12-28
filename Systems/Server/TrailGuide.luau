-- World | Measure a 3D route, sample its tangent and find the nearest permitted point without jumping across switchbacks.
-- Feed one XYZ centerline from terrain.json or an authored chain. Cache it once in map space. Limit nearest searches to a window around prior progress, then transform back to the world and check actual ground.
local G = require(script.Parent.Guard)
local M = {}
local function vector(v)
	return type(v) == "table"
		and G.number(v[1], -1000000, 1000000)
		and G.number(v[2], -1000000, 1000000)
		and G.number(v[3], -1000000, 1000000)
end
local function place(s, d)
	local v = {}
	for k = 1, 3 do
		v[k] = s.start[k] + s.direction[k] * (d - s.at)
	end
	return v
end
function M.new(nodes)
	assert(type(nodes) == "table" and #nodes >= 2 and #nodes <= 4096)
	local segments, total = {}, 0
	for i = 1, #nodes do
		local v = nodes[i]
		assert(vector(v))
		if i == 1 then
			continue
		end
		local p = nodes[i - 1]
		local x, y, z = v[1] - p[1], v[2] - p[2], v[3] - p[3]
		local length = math.sqrt(x * x + y * y + z * z)
		if length > 0.00001 then
			table.insert(
				segments,
				{ start = { p[1], p[2], p[3] }, direction = { x / length, y / length, z / length }, at = total, finish = total
					+ length, index = i
					- 1 }
			)
			total += length
		end
	end
	assert(#segments > 0)
	local route = {}
	function route:length()
		return total
	end
	local function locate(d)
		local a, b = 1, #segments
		while a < b do
			local i = math.floor((a + b) / 2)
			if segments[i].finish > d then
				b = i
			else
				a = i + 1
			end
		end
		return a
	end
	function route:at(distance)
		if not G.number(distance) then
			return nil
		end
		local d = math.clamp(distance, 0, total)
		local s = segments[locate(d)]
		return place(s, d), table.clone(s.direction), s.index
	end
	function route:nearest(pos, low, high)
		if low == nil then
			low = 0
		end
		if high == nil then
			high = total
		end
		if not vector(pos) or not G.number(low, 0, total) or not G.number(high, low, total) then
			return nil
		end
		local best, error2, point = nil, math.huge, nil
		for i = locate(low), locate(high) do
			local s = segments[i]
			local d = s.at
			for k = 1, 3 do
				d += (pos[k] - s.start[k]) * s.direction[k]
			end
			d = math.clamp(d, math.max(low, s.at), math.min(high, s.finish))
			local q = place(s, d)
			local e = 0
			for k = 1, 3 do
				e += (pos[k] - q[k]) ^ 2
			end
			if e < error2 then
				best, error2, point = d, e, q
			end
		end
		return best, math.sqrt(error2), point
	end
	return route
end
return M
