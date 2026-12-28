-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local arm = M.sample("AcornScout_ArmA", 0.215, 5)
	local foot = M.sample("AcornScout_LegA", 0.215, 5)
	assert(math.abs(arm.degrees - 27) < 1e-6 and foot.degrees < 0)
	local aim = M.sample("HarborCannon_Aim_Glow", 1.0125, 3)
	assert(aim.yaw > 46.99 and aim.degrees > 16.99)
	assert(M.sample("AcornScout_Neck_Glow", 0.5, 5).degrees == M.sample("AcornScout_Neck", 0.5, 5).degrees)
	assert(M.sample("SupplyDrone_FrontR", 1, 4).axis == "Y" and M.sample("RailCart_FrontR", 1, 4).axis == "X")
	assert(M.sample("OakDesk_Drawer", 1.79, 3).studs < -1)
	assert(M.sample("OakDesk_Drawer", 1.79, 6).studs == 2 * M.sample("OakDesk_Drawer", 1.79, 3).studs)
	assert(M.sample("Lid", 0, 2).degrees == 0)
	assert(not M.sample("Foo", 0.24, 2) and not M.sample("Lid", 0 / 0, 2))
end
