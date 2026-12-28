-- Puzzle | Create solvable sliding tiles, track legal moves and recognize a restored picture.
-- Expose a numbered board to the client. Keep the current blank and move counter on the server.
local Guard = require(script.Parent.Guard)
local B = {}
function B.move(s, i)
	if not Guard.integer(i, 1, #s.board) then
		return false
	end
	local gap = math.abs(i - s.blank)
	if gap ~= s.width and not (gap == 1 and math.floor((i - 1) / s.width) == math.floor((s.blank - 1) / s.width)) then
		return false
	end
	s.board[s.blank], s.board[i] = s.board[i], 0
	s.blank = i
	s.moves += 1
	for j = 1, #s.board - 1 do
		if s.board[j] ~= j then
			return true, false
		end
	end
	return true, true
end
function B.new(width, steps, random)
	assert(Guard.integer(width, 2, 12) and Guard.integer(steps, 0, 2000))
	local s = { board = {}, blank = width ^ 2, width = width, moves = 0 }
	for i = 1, s.blank do
		s.board[i] = i
	end
	s.board[s.blank] = 0
	local prev = 0
	for _ = 1, steps do
		local j = s.blank
		local a = {}
		if j > width then
			table.insert(a, j - width)
		end
		if j <= #s.board - width then
			table.insert(a, j + width)
		end
		if j % width ~= 1 then
			table.insert(a, j - 1)
		end
		if j % width ~= 0 then
			table.insert(a, j + 1)
		end
		local k = table.find(a, prev)
		if k then
			table.remove(a, k)
		end
		prev = j
		assert(B.move(s, a[random(1, #a)]))
	end
	s.moves = 0
	return s
end
return B
