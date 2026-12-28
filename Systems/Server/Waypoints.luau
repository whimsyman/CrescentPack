-- Tower defense | Convert distance along a polyline into a stable 3D path position.
-- Bake path lengths once, skip duplicate nodes and advance each unit by server speed times elapsed time.
local Path = {}
function Path.new(points)
	assert(#points >= 2)
	local route = {}
	local length = 0
	for i = 2, #points do
		local a, b = points[i - 1], points[i]
		local size = math.sqrt((b[1] - a[1]) ^ 2 + (b[2] - a[2]) ^ 2 + (b[3] - a[3]) ^ 2)
		if size > 0 then
			table.insert(route, { start = length, size = size, a = a, b = b })
			length += size
		end
	end
	assert(length > 0)
	return function(distance)
		local d = math.clamp(distance, 0, length)
		for i, row in route do
			if d <= row.start + row.size or i == #route then
				local t = (d - row.start) / row.size
				local v = {}
				for j = 1, 3 do
					v[j] = row.a[j] + (row.b[j] - row.a[j]) * t
				end
				return v, d >= length
			end
		end
	end,
		length
end
return Path
