-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	assert(M.matches("RightHand", "WoodcutAxe", "WoodcutAxe", 1))
	assert(M.matches("Right Arm", "KestrelSword", "KestrelSword", 1))
	assert(not M.matches("HumanoidRootPart", "KestrelSword", "KestrelSword", 1))
	assert(not M.matches("RightHand", "BasaltPick", "WoodcutAxe", 1))
	assert(not M.matches("Right Arm", "KestrelSword", "KestrelSword", 1.1))
	assert(not M.matches("RightHand", "KestrelSword", "KestrelSword", 0/0))
	assert(not M.matches("RightHand", "", "", 1))
	assert(not M.matches("RightHand", nil, nil, 1))
	assert(not M.mount(nil, nil, nil))
end
