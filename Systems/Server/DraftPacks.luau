-- Cards | Pass a synchronized table of card packs after every seat makes one selection.
-- Send each seat its own pack. Use the round revision to reject late choices and a server clock to handle disconnected seats.
local Guard = require(script.Parent.Guard)
local Draft = {}
function Draft.new(packs, direction)
	assert(#packs >= 2 and #packs <= 16 and #packs[1] > 0 and (direction == 1 or direction == -1))
	local s = { packs = {}, pool = {}, turn = 1, direction = direction, locked = {} }
	for i, p in packs do
		assert(#p == #packs[1])
		s.packs[i] = table.clone(p)
		s.pool[i] = {}
	end
	return s
end
function Draft.pick(s, turn, seat, index)
	if s.done or s.turn ~= turn or not Guard.integer(seat, 1, #s.packs) or s.locked[seat] then
		return false
	end
	if not Guard.integer(index, 1, #s.packs[seat]) then
		return false
	end
	s.locked[seat] = index
	for i = 1, #s.packs do
		if not s.locked[i] then
			return true, "waiting"
		end
	end
	local nextPacks = {}
	for i, p in s.packs do
		table.insert(s.pool[i], table.remove(p, s.locked[i]))
		nextPacks[(i - 1 + s.direction) % #s.packs + 1] = p
	end
	s.packs = nextPacks
	s.done = #s.packs[1] == 0
	s.turn += 1
	table.clear(s.locked)
	return true, if s.done then "finished" else "passed"
end
return Draft
