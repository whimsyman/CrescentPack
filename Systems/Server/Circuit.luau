-- Puzzle | Rotate pipes and flood connected reciprocal sockets to verify powered targets and leaks.
-- Encode sockets as bits 1 north, 2 east, 4 south, 8 west. Choose whether an open end prevents completion.
local Guard = require(script.Parent.Guard)
local C = {}
function C.rotate(code, turns)
	if not Guard.integer(code, 0, 15) or not Guard.integer(turns, 0, 3) then
		return nil
	end
	for _ = 1, turns do
		code = (code * 2) % 16 + math.floor(code / 8)
	end
	return code
end
function C.trace(tiles, w, source, targets, sealed)
	assert(Guard.integer(w, 2, 128) and #tiles % w == 0 and #tiles <= 16384 and Guard.integer(source, 1, #tiles))
	local visited = { [source] = true }
	local todo = { source }
	local leaks = 0
	while #todo > 0 do
		local i = table.remove(todo)
		for d, offset in { -w, 1, w, -1 } do
			if bit32.band(tiles[i], 2 ^ (d - 1)) == 0 then
				continue
			end
			local j = i + offset
			local outside = (d == 2 and i % w == 0) or (d == 4 and i % w == 1)
			if outside or not tiles[j] or bit32.band(tiles[j], 2 ^ ((d + 1) % 4)) == 0 then
				leaks += 1
			elseif not visited[j] then
				visited[j] = true
				table.insert(todo, j)
			end
		end
	end
	local done = not sealed or leaks == 0
	for _, i in targets do
		if not visited[i] then
			done = false
		end
	end
	return done, visited, leaks
end
return C
