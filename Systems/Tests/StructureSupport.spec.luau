-- Pure Luau. Pass in the server module and fresh fixtures.
return function(M)
	local r = {
		Slab = { grounded = true, supports = { "Wall" } },
		Wall = { supports = { "Roof" } },
		Roof = {
			supports = { "Wall" },
		},
	}
	assert(#M.preview(r) == 0)
	local lost = M.preview(r, "Slab")
	assert(lost[1] == "Roof" and lost[2] == "Wall")
	r.Post = { grounded = true, supports = { "Roof" } }
	assert(#M.preview(r, "Slab") == 0 and not M.preview(r, "Door"))
end
