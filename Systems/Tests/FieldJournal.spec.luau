-- Pure Luau. Exercise fresh state and failure cases.
return function(M)
	local list = { "Crane", "Newt", "Lynx" }
	local journal = M.new(list, { 1, 2, 3 })
	local first = journal:record("Crane", 25)
	assert(first.new and first.unlocks[1] == 1 and first.count == 1)
	assert(not journal:record("Crane", 25) and not journal:record("Frog", 50))
	local better = journal:record("Crane", 70)
	assert(better.gain == 45 and not better.new and #better.unlocks == 0)
	local photo = journal:record("Newt", 35)
	assert(photo.points == 105 and photo.unlocks[1] == 2)
	local saved = journal:snapshot()
	local copy = M.new(list, { 1, 2, 3 }, saved)
	saved.scores.Crane = 99
	assert(copy:record("Crane", 80).gain == 10 and journal:snapshot().scores.Crane == 70)
	assert(not copy:record("Lynx", 101) and not copy:record("Lynx", 0 / 0))
	local final = copy:record("Lynx", 100)
	assert(final.count == 3 and final.points == 215 and #final.unlocks == 1 and final.unlocks[1] == 3)
	assert(not pcall(M.new, list, { 2, 2 }) and not pcall(M.new, { "A", "A" }, { 1 }))
end
