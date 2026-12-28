-- Pure Luau. Exercise fresh state and failure cases.
return function(M)
	local s = M.new(3, 3)
	assert(not s:move(1, true, "Grass", 0.1))
	local a = s:move(2, true, "Grass", 0)
	local b = s:move(3, true, "LeafyGrass", 0)
	assert(a.foot == "Left" and b.foot == "Right" and a.take == 1 and b.take == 2)
	assert(a.sound == "footstep_grass" and a.sound == b.sound)
	assert(not s:move(2, true, "Grass", 1) and not s:move(0, false, "Grass", 1))
	assert(not s:move(2, true, "Grass", 1) and not s:move(200, true, "Sand", 1))
	local f = s:move(6, true, "DiamondPlate", 1)
	assert(f.skipped == 1 and f.sound == "footstep_metal" and f.take == 3 and f.foot == "Right")
	assert(M.surface("Water") == "footstep_shallow_water" and M.surface("Unknown") == "footstep_stone")
	s:reset()
	assert(not s:move(0 / 0, true, "Metal", 0) and s:move(3, true, "Mud", 1).foot == "Left")
	local single = M.new(2, 1)
	for _ = 1, 12 do
		assert(single:move(2, true, "Snow", 1).take == 1)
	end
end
