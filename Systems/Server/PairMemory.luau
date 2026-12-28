-- Puzzle | Resolve a two-card memory game with delayed reveal, turn rotation and private face values.
-- Keep faces server-side and replicate only the two revealed IDs. Call advance on the server clock before accepting the next reveal.
local Guard = require(script.Parent.Guard)
local P = {}
function P.new(faces, seats, delay)
	assert(#faces >= 2 and #faces <= 256 and Guard.integer(seats, 1, 32) and Guard.number(delay, 0, 20))
	local counts = {}
	for _, key in faces do
		counts[key] = (counts[key] or 0) + 1
	end
	for _, n in counts do
		assert(n == 2)
	end
	return {
		faces = table.clone(faces),
		scores = table.create(seats, 0),
		found = {},
		seat = 1,
		delay = delay,
		left = #faces,
	}
end
function P.advance(s, t)
	if not s.untilTime or not Guard.number(t, s.untilTime) then
		return false
	end
	if not s.found[s.first] then
		s.seat = s.seat % #s.scores + 1
	end
	s.first = nil
	s.untilTime = nil
	return true
end
function P.flip(s, seat, i, t)
	if
		seat ~= s.seat
		or s.untilTime
		or not Guard.integer(i, 1, #s.faces)
		or s.found[i]
		or s.first == i
		or not Guard.number(t, 0)
	then
		return nil
	end
	if not s.first then
		s.first = i
		return s.faces[i], "first"
	end
	s.untilTime = t + s.delay
	if s.faces[i] ~= s.faces[s.first] then
		return s.faces[i], "miss"
	end
	s.found[i] = true
	s.found[s.first] = true
	s.scores[seat] += 1
	s.left -= 2
	return s.faces[i], if s.left == 0 then "finished" else "pair"
end
return P
