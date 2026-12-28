-- Puzzle | Detect overlapping symbol sequences and report progress after each input.
-- Give the server a fixed solution. Debounce switch contacts and retain matching suffixes when a guess is wrong.
local Puzzle = {}
function Puzzle.new(pattern)
	assert(#pattern >= 1 and #pattern <= 64)
	local recent = {}
	return function(value)
		if value == nil then
			table.clear(recent)
			return 0, false
		end
		table.insert(recent, value)
		if #recent > #pattern then
			table.remove(recent, 1)
		end
		for length = #recent, 1, -1 do
			local ok = true
			for i = 1, length do
				if recent[#recent - length + i] ~= pattern[i] then
					ok = false
					break
				end
			end
			if ok then
				local solved = length == #pattern
				if solved then
					table.clear(recent)
				end
				return length, solved
			end
		end
		return 0, false
	end
end
return Puzzle
