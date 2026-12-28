-- Puzzle | Toggle a cell and its neighbors on a rectangular lights-out board with a guaranteed solution.
-- Scramble by applying legal moves to an empty board. A repeated move is its own inverse.
local Guard = require(script.Parent.Guard)
local B = {}
function B.press(s, i)
	if not Guard.integer(i, 1, s.w * s.h) then
		return nil
	end
	local out = table.clone(s)
	out.on = table.clone(s.on)
	local function flip(k)
		if out.on[k] then
			out.on[k] = nil
		else
			out.on[k] = true
		end
	end
	flip(i)
	if i > s.w then
		flip(i - s.w)
	end
	if i <= s.w * (s.h - 1) then
		flip(i + s.w)
	end
	if i % s.w ~= 1 then
		flip(i - 1)
	end
	if i % s.w ~= 0 then
		flip(i + 1)
	end
	out.moves += 1
	return out, next(out.on) == nil
end
function B.new(w, h, moves)
	assert(Guard.integer(w, 2, 32) and Guard.integer(h, 2, 32) and #moves <= 2048)
	local s = { w = w, h = h, on = {}, moves = 0 }
	for _, i in moves do
		s = assert(B.press(s, i))
	end
	s.moves = 0
	return s
end
return B
