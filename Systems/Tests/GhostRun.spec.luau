-- Pure Luau. Exercise fresh state and failure cases.
return function(M)
	local run = M.new(3, 100, 0.5)
	assert(not run:record(1, 0, 0, 0, 0))
	assert(run:record(0, 0, 0, 0, 350) and not run:finish())
	assert(not run:record(0, 1, 0, 0, 0) and not run:record(0.1, 35, 0, 0, 1))
	assert(not run:record(2, 1, 1, 1, 1) and not run:record(0.1, 0 / 0, 0, 0, 30))
	assert(run:record(0.5, 40, 0, 0, 10) and run:record(1, 40, 30, 0, -10))
	assert(not run:record(1.1, 40, 31, 0, -11))
	local play, t = run:finish()
	assert(t == 1 and play(0).yaw == 350 and play(0.25).yaw == 0 and play(0.25).x == 20)
	assert(play(0.75).y == 15 and play(1).yaw == 350 and not play(1.01) and not run:finish())
end
