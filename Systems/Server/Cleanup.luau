-- Foundation | Release connections, objects and callbacks in reverse order with idempotent teardown.
-- Create a fresh cleanup group for each character or round. Disposing an old group twice has no side effects.
local Cleanup = {}
function Cleanup.new()
	local pending = {}
	local closed = false
	local group = {}
	local function dispose(item)
		if type(item) == "function" then
			item()
		elseif typeof(item) == "RBXScriptConnection" then
			item:Disconnect()
		else
			item:Destroy()
		end
	end
	function group:add(item)
		if closed then
			dispose(item)
		else
			table.insert(pending, item)
		end
		return item
	end
	function group:destroy()
		if closed then
			return {}
		end
		closed = true
		local failures = {}
		for i = #pending, 1, -1 do
			local ok, err = pcall(dispose, pending[i])
			if not ok then
				table.insert(failures, tostring(err))
			end
		end
		table.clear(pending)
		return failures
	end
	return group
end
return Cleanup
