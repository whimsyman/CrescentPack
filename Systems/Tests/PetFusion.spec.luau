-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local a =
		{ a = { species = "cub", level = 2 }, b = { species = "cub", level = 6 }, c = { species = "cub", level = 4 } }
	local r = { cub = { result = "lynx", bonus = 0.3 } }
	local ids = { "a", "b", "c" }
	assert(not M.plan(a, { "a", "a", "c" }, {}, r, "d") and not M.plan(a, ids, { b = true }, r, "d"))
	local n = M.plan(a, ids, {}, r, "d")
	assert(not n.a and a.a and n.d.species == "lynx" and n.d.level == 6)
end
