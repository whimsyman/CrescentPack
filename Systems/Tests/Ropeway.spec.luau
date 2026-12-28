-- Pure Luau. Exercise fresh state and failure cases.
return function(M)
	local rail = M.new({ { 0, 0, 0 }, { 3, 4, 0 }, { 3, 4, 5 } }, 100, 4, 2)
	assert(not rail:pose(99) and not rail:pose(0 / 0))
	local mid = rail:pose(102)
	assert(mid.progress == 0.5 and mid.speed == 3.75 and mid.tangent[3] == 1)
	assert(not rail:canBoard(102, "B", 0, 0))
	local stop = rail:pose(104)
	assert(stop.station == "B" and stop.speed == 0 and rail:canBoard(104, "B", 0, 1))
	assert(not rail:canBoard(105.98, "B", 0, 0.05))
	assert(not rail:canBoard(106, "B", 0, 0) and rail:pose(108).speed < 0)
	assert(rail:canBoard(110, "A", 1, 0.12))
	assert(not rail:canBoard(116, "B", 0, 0.1) and rail:canBoard(116, "B", 2, 0.1))
end
