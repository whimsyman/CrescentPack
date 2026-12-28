-- Building | Audit an entire saved layout against plot bounds, unique object IDs, occupied cells and material costs.
-- Validate a draft layout in memory first. Apply the approved copy only after a server permission check and payment. Convert plot cells to world coordinates during placement.
local G = require(script.Parent.Guard)
local BuildGrid = require(script.Parent.BuildGrid)
local Plan = {}
function Plan.audit(width, depth, rows, catalog, budget)
	if type(rows) ~= "table" or not G.integer(#rows, 0, 512) or not G.integer(budget, 0, 1e12) then
		return nil, "input"
	end
	local grid = BuildGrid.new(width, depth)
	local result = { cost = 0, placements = {} }
	local n = 0
	for i in rows do
		n += 1
		if not G.integer(i, 1, #rows) or n > 512 then
			return nil, "sparse"
		end
	end
	if n ~= #rows then
		return nil, "sparse"
	end
	for i, row in rows do
		if
			not G.only(row, { id = true, item = true, x = true, z = true, turn = true })
			or not G.id(row.id)
			or not G.id(row.item)
		then
			return nil, "fields", i
		end
		local part = catalog[row.item]
		if not part or not G.integer(part.price, 0, 1e8) then
			return nil, "catalog", i
		end
		if not grid:place(row.id, row.x, row.z, part.w, part.d, row.turn) then
			return nil, "overlap", i
		end
		result.cost += part.price
		if result.cost > budget then
			return nil, "budget", i
		end
		result.placements[i] = table.clone(row)
	end
	return result
end
return Plan
