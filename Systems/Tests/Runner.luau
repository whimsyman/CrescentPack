-- Run in a private Studio server from the test.project.json tree.
-- require(game:GetService("ServerScriptService").CrescentTests.Runner)()
return function(only)
	local root = game:GetService("ServerScriptService"):WaitForChild("Crescent", 10)
	assert(root, "Map crescent/Server into ServerScriptService.Crescent")
	local passed, failed = 0, {}
	local specs = script.Parent:GetChildren()
	table.sort(specs, function(a, b)
		return a.Name < b.Name
	end)
	for _, spec in specs do
		local name = spec.Name:match("^(%w+)%.spec$")
		if name and spec:IsA("ModuleScript") and (only == nil or only == name) then
			local ok, problem = pcall(function()
				local test = require(spec)
				local target = root:FindFirstChild(name)
				assert(target, "Missing module " .. name)
				test(require(target))
			end)
			if ok then
				passed += 1
			else
				table.insert(failed, name .. "  " .. tostring(problem))
			end
		end
	end
	assert(passed + #failed > 0, "No matching specs found")
	assert(#failed == 0, table.concat(failed, "\n"))
	print("Crescent passed", passed, "specs")
	return passed
end
